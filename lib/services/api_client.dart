import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

String _resolveDefaultBaseUrl() {
  const configured = String.fromEnvironment('API_BASE_URL');
  if (configured.isNotEmpty) return configured;
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    return 'http://10.0.2.2:8000/api/v1';
  }
  return 'http://127.0.0.1:8000/api/v1';
}

class HairWiseApiClient {
  HairWiseApiClient({
    String? baseUrl,
    http.Client? httpClient,
  })  : baseUrl = baseUrl ?? _resolveDefaultBaseUrl(),
        _client = httpClient ?? http.Client();

  final String baseUrl;
  final http.Client _client;
  String? _accessToken;

  void setToken(String? token) {
    _accessToken = token;
  }

  String resolveMediaUrl(String pathOrUrl) {
    if (pathOrUrl.startsWith('http://') || pathOrUrl.startsWith('https://')) {
      return pathOrUrl;
    }
    if (pathOrUrl.startsWith('/')) {
      final parsed = Uri.tryParse(baseUrl);
      if (parsed != null && parsed.hasScheme && parsed.host.isNotEmpty) {
        return '${parsed.origin}$pathOrUrl';
      }
    }
    return pathOrUrl;
  }

  Map<String, String> _headers({bool authenticated = true}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (authenticated &&
        _accessToken != null &&
        _accessToken!.isNotEmpty &&
        _accessToken != 'local-session') {
      headers['Authorization'] = 'Bearer $_accessToken';
    }
    return headers;
  }

  Future<dynamic> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = _headers(authenticated: authenticated);
    late http.Response response;

    switch (method) {
      case 'GET':
        response = await _client.get(uri, headers: headers).timeout(const Duration(seconds: 12));
      case 'POST':
        response = await _client
            .post(uri, headers: headers, body: body != null ? jsonEncode(body) : null)
            .timeout(const Duration(seconds: 12));
      case 'PUT':
        response = await _client
            .put(uri, headers: headers, body: body != null ? jsonEncode(body) : null)
            .timeout(const Duration(seconds: 12));
      case 'PATCH':
        response = await _client
            .patch(uri, headers: headers, body: body != null ? jsonEncode(body) : null)
            .timeout(const Duration(seconds: 12));
      default:
        throw UnsupportedError('Unsupported HTTP method: $method');
    }

    final decoded = response.body.isNotEmpty ? jsonDecode(response.body) : null;
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    final detail = decoded is Map<String, dynamic> && decoded['detail'] != null
        ? decoded['detail'].toString()
        : 'Request failed with status ${response.statusCode}';
    throw ApiException(response.statusCode, detail);
  }

  Future<String?> sendOtp({
    required String countryCode,
    required String mobileNumber,
    String purpose = 'register',
  }) async {
    final res = await _request(
      'POST',
      '/auth/send-otp',
      authenticated: false,
      body: {
        'country_code': countryCode,
        'mobile_number': mobileNumber,
        'purpose': purpose,
      },
    );
    if (res is Map<String, dynamic> && res['dev_otp'] != null) {
      return res['dev_otp'].toString();
    }
    return null;
  }

  Future<Map<String, dynamic>> verifyOtp({
    required String countryCode,
    required String mobileNumber,
    required String otpCode,
    String? password,
  }) async {
    final res = await _request(
      'POST',
      '/auth/verify-otp',
      authenticated: false,
      body: {
        'country_code': countryCode,
        'mobile_number': mobileNumber,
        'otp_code': otpCode,
        if (password != null && password.isNotEmpty) 'password': password,
      },
    );
    return res as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> login({
    required String countryCode,
    required String mobileNumber,
    required String password,
  }) async {
    final res = await _request(
      'POST',
      '/auth/login',
      authenticated: false,
      body: {
        'country_code': countryCode,
        'mobile_number': mobileNumber,
        'password': password,
      },
    );
    return res as Map<String, dynamic>;
  }

  Future<void> resetPassword({
    required String countryCode,
    required String mobileNumber,
    required String otpCode,
    required String newPassword,
  }) async {
    await _request(
      'POST',
      '/auth/reset-password',
      authenticated: false,
      body: {
        'country_code': countryCode,
        'mobile_number': mobileNumber,
        'otp_code': otpCode,
        'new_password': newPassword,
      },
    );
  }

  Future<Map<String, dynamic>> getProfile() async {
    final res = await _request('GET', '/profile');
    return res as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> payload) async {
    final res = await _request('PUT', '/profile', body: payload);
    return res as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>?> getLatestQuestionnaire() async {
    final res = await _request('GET', '/questionnaire');
    if (res == null) return null;
    return res as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> submitQuestionnaire(Map<String, dynamic> payload) async {
    final res = await _request('POST', '/questionnaire', body: payload);
    return res as Map<String, dynamic>;
  }

  Future<List<dynamic>> listAssessments() async {
    final res = await _request('GET', '/assessments');
    return res as List<dynamic>;
  }

  Future<Map<String, dynamic>> getCarePlan() async {
    final res = await _request('GET', '/care-plan');
    return res as Map<String, dynamic>;
  }

  Future<String> uploadScalpImageBytes(
    Uint8List bytes, {
    String filename = 'scalp.jpg',
  }) async {
    final uri = Uri.parse('$baseUrl/assessments/upload');
    final request = http.MultipartRequest('POST', uri);
    if (_accessToken != null &&
        _accessToken!.isNotEmpty &&
        _accessToken != 'local-session') {
      request.headers['Authorization'] = 'Bearer $_accessToken';
    }
    final lower = filename.toLowerCase();
    final mediaType = lower.endsWith('.png')
        ? MediaType('image', 'png')
        : lower.endsWith('.webp')
            ? MediaType('image', 'webp')
            : MediaType('image', 'jpeg');
    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        bytes,
        filename: filename,
        contentType: mediaType,
      ),
    );
    final streamed = await request.send().timeout(const Duration(seconds: 20));
    final body = await streamed.stream.bytesToString();
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    if (streamed.statusCode >= 200 && streamed.statusCode < 300) {
      return decoded['image_url'].toString();
    }
    throw ApiException(streamed.statusCode, (decoded['detail'] ?? 'Upload failed').toString());
  }

  Future<Map<String, dynamic>> createAssessment({
    required String title,
    required String imageUrl,
    String? notes,
  }) async {
    final res = await _request(
      'POST',
      '/assessments',
      body: {
        'title': title,
        'image_url': imageUrl,
        if (notes != null) 'notes': notes,
      },
    );
    return res as Map<String, dynamic>;
  }

  Future<void> updateAssessmentNotes(int assessmentId, String notes) async {
    await _request('PATCH', '/assessments/$assessmentId/notes', body: {'notes': notes});
  }

  Future<List<dynamic>> fetchProducts({String? category, String? query}) async {
    final params = <String, String>{};
    if (category != null && category != 'All') params['category'] = category;
    if (query != null && query.trim().isNotEmpty) params['q'] = query.trim();
    final qs = params.isEmpty ? '' : '?${Uri(queryParameters: params).query}';
    final res = await _request('GET', '/products$qs');
    return res as List<dynamic>;
  }

  Future<bool> toggleProductFavorite(int productId) async {
    final res = await _request('POST', '/products/$productId/favorite') as Map<String, dynamic>;
    return res['is_favorite'] == true;
  }

  Future<List<dynamic>> listSpecialists() async {
    final res = await _request('GET', '/specialists');
    return res as List<dynamic>;
  }

  Future<List<dynamic>> listConsultations() async {
    final res = await _request('GET', '/consultations');
    return res as List<dynamic>;
  }

  Future<Map<String, dynamic>> bookConsultation({
    required int specialistId,
    required String slotDate,
    required String slotTime,
  }) async {
    final res = await _request(
      'POST',
      '/consultations',
      body: {
        'specialist_id': specialistId,
        'slot_date': slotDate,
        'slot_time': slotTime,
      },
    );
    return res as Map<String, dynamic>;
  }

  Future<List<dynamic>> listAssistantMessages() async {
    final res = await _request('GET', '/assistant/messages');
    return res as List<dynamic>;
  }

  Future<List<dynamic>> sendAssistantMessage(String message) async {
    final res = await _request('POST', '/assistant/messages', body: {'message': message});
    return res as List<dynamic>;
  }

  Future<List<dynamic>> listNotifications() async {
    final res = await _request('GET', '/notifications');
    return res as List<dynamic>;
  }

  Future<Map<String, dynamic>> markNotificationRead(int notificationId) async {
    final res = await _request('PATCH', '/notifications/$notificationId/read');
    return res as Map<String, dynamic>;
  }
}
