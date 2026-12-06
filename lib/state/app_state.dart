import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/hairwise_assets.dart';
import '../models/hairwise_models.dart';
import '../services/api_client.dart';

class HairWiseAppState extends ChangeNotifier {
  HairWiseAppState({HairWiseApiClient? apiClient})
      : api = apiClient ?? HairWiseApiClient();

  final HairWiseApiClient api;

  static const _tokenKey = 'hairwise_access_token';
  String? _token;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;
  bool get hasValidJwt =>
      _token != null && _token!.isNotEmpty && _token != 'local-session';

  UserProfile profile = const UserProfile(avatarUrl: HairWiseAssets.avatarSatyam);
  QuestionnaireAnswers questionnaire = const QuestionnaireAnswers();

  String? selectedCapturedImagePath;
  Uint8List? selectedCapturedImageBytes;
  String? selectedCapturedImageName;
  String personalNotes =
      'Switched to lukewarm water and started evening serum 3 weeks ago.';

  int bagCount = 0;

  List<HairAssessment> assessments = [
    const HairAssessment(
      id: 3,
      title: 'Crown Check #3',
      dateLabel: '04 Dec 2026',
      imageUrl: HairWiseAssets.scalpSampleAfter,
      patternLabel: 'Mild Crown Thinning Pattern',
      confidencePct: 84,
      summary:
          'Visible scalp spacing around the crown is slightly wider than surrounding density, with minimal signs of surface flaking.',
      observations: [
        'Early-stage thinning pattern at crown',
        'Scalp surface appears calm without visible redness',
      ],
      subtitle: 'Mild crown thinning • Calm scalp surface',
    ),
    const HairAssessment(
      id: 2,
      title: 'Crown Check #2',
      dateLabel: '28 Oct 2026',
      imageUrl: HairWiseAssets.scalpSampleAfter,
      patternLabel: 'Mild Crown Thinning Pattern',
      confidencePct: 81,
      summary: 'Routine consistency improved with mild surface dryness.',
      observations: ['Routine consistency improved', 'Mild dryness'],
      subtitle: 'Routine consistency improved • Mild dryness',
    ),
    const HairAssessment(
      id: 1,
      title: 'Baseline Check #1',
      dateLabel: '15 Sep 2026',
      imageUrl: HairWiseAssets.scalpSampleBefore,
      patternLabel: 'Baseline Crown Scan',
      confidencePct: 79,
      summary: 'Initial baseline scalp scan captured.',
      observations: ['Initial baseline captured'],
      subtitle: 'Initial baseline captured',
    ),
  ];

  final Map<String, CareRoutine> careRoutines = {
    'morning': const CareRoutine(
      title: 'Morning Scalp & Nutrition',
      subtitle: 'Gentle detangling + protein-rich breakfast',
      detail:
          'Use a wide-tooth wooden comb on dry hair and aim for 500ml water within 30 minutes of waking.',
    ),
    'evening': const CareRoutine(
      title: 'Evening Peptide Serum',
      subtitle: 'Apply 1ml to crown & massage 3 mins',
      detail:
          'Gentle fingertip massage supports local circulation before your 7–8 hour sleep window.',
    ),
    'weekly': const CareRoutine(
      title: 'Weekly Scalp Reset',
      subtitle: 'Mild shampoo 3x/week + Sunday oil massage',
      detail:
          'Avoid hot water while rinsing; use lukewarm water to protect the scalp moisture barrier.',
    ),
  };

  List<HairProduct> products = [
    const HairProduct(
      id: 1,
      name: 'FolliCare Peptide Serum',
      brand: 'FolliCare Labs',
      category: 'Hair Serums',
      priceInr: 799,
      description:
          'Lightweight botanical peptide serum formulated to support scalp nourishment and crown density.',
      imageUrl: HairWiseAssets.productSerum,
    ),
    const HairProduct(
      id: 2,
      name: 'PureRoot Gentle Cleanser',
      brand: 'PureRoot Naturals',
      category: 'Shampoos',
      priceInr: 549,
      description:
          'Sulphate-free botanical cleanser that gently removes buildup while keeping the scalp hydrated.',
      imageUrl: HairWiseAssets.productShampoo,
    ),
    const HairProduct(
      id: 3,
      name: 'VedaRoot Rosemary Oil',
      brand: 'VedaRoot Botanicals',
      category: 'Hair Oils',
      priceInr: 449,
      description:
          'Cold-pressed rosemary and bhringraj infusion designed for relaxing weekly scalp massages.',
      imageUrl: HairWiseAssets.productSerum,
    ),
    const HairProduct(
      id: 4,
      name: 'NutriStrand Biotin + Zinc',
      brand: 'NutriStrand',
      category: 'Supplements',
      priceInr: 699,
      description:
          'Daily nutritional support blend with biotin, zinc, and iron-friendly botanical extracts.',
      imageUrl: HairWiseAssets.productShampoo,
    ),
  ];

  List<SpecialistDoctor> specialists = [
    const SpecialistDoctor(
      id: 1,
      name: 'Dr. Ananya Verma',
      credentials: 'MD Dermatology • 8 yrs exp (Sample)',
      feeInr: 499,
      bio:
          'Focuses on early-stage thinning, scalp barrier health, and nutrition-led care plans.',
      nextSlotLabel: 'Next slot: Today, 5:00 PM',
      avatarUrl: HairWiseAssets.doctorAnanya,
    ),
    const SpecialistDoctor(
      id: 2,
      name: 'Dr. Rohan Mehta',
      credentials: 'Trichology Specialist • 10 yrs exp (Sample)',
      feeInr: 599,
      bio:
          'Specialises in pattern hair loss guidance and long-term density tracking.',
      nextSlotLabel: 'Next slot: Tomorrow, 11:30 AM',
      avatarUrl: HairWiseAssets.doctorRohan,
    ),
  ];

  List<ConsultationBooking> bookings = [
    const ConsultationBooking(
      id: 1,
      specialistId: 1,
      specialistName: 'Dr. Ananya Verma',
      slotDate: '05 Dec 2026',
      slotTime: '05:00 PM',
      mode: 'Video Consultation',
      status: 'Confirmed',
    ),
  ];

  List<AssistantChatMessage> messages = [
    const AssistantChatMessage(
      sender: 'assistant',
      message:
          'Hi Satyam! Based on your recent crown check, how can I help with your hair-care routine today?',
    ),
    const AssistantChatMessage(
      sender: 'user',
      message: 'How frequently should I wash my hair?',
    ),
    const AssistantChatMessage(
      sender: 'assistant',
      message:
          'For mild dryness and early thinning, washing 3 times a week with a gentle, sulphate-free cleanser helps keep the scalp balanced without stripping natural oils.',
    ),
  ];

  List<AppNotificationItem> notifications = [
    const AppNotificationItem(
      id: 1,
      title: 'Assessment Reminder',
      body: 'Your next scalp progress check is coming up in 14 days.',
      timeLabel: '2h ago',
      iconName: 'photo_camera',
      isRead: false,
    ),
    const AppNotificationItem(
      id: 2,
      title: 'Evening Routine',
      body: 'Time for your 3-minute evening scalp massage.',
      timeLabel: 'Yesterday',
      iconName: 'bedtime',
      isRead: true,
    ),
    const AppNotificationItem(
      id: 3,
      title: 'Appointment Update',
      body: 'Your video consultation with Dr. Ananya Verma is confirmed.',
      timeLabel: '02 Dec',
      iconName: 'event_available',
      isRead: true,
    ),
  ];

  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
    api.setToken(_token);
    notifyListeners();
    if (hasValidJwt) {
      await syncFromBackend();
    }
  }

  Future<void> setAuthSession(String token, {String? countryCode, String? mobile}) async {
    _token = token;
    api.setToken(token);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    if (countryCode != null || mobile != null) {
      profile = profile.copyWith(
        countryCode: countryCode ?? profile.countryCode,
        mobileNumber: mobile ?? profile.mobileNumber,
      );
    }
    notifyListeners();
    if (hasValidJwt) {
      await syncFromBackend();
    }
  }

  Future<void> syncFromBackend() async {
    if (!hasValidJwt) return;
    try {
      final profileJson = await api.getProfile();
      profile = UserProfile.fromProfileJson(
        profileJson,
        fallbackAvatarUrl: HairWiseAssets.avatarSatyam,
      );
    } catch (_) {}

    try {
      final qJson = await api.getLatestQuestionnaire();
      if (qJson != null) {
        questionnaire = QuestionnaireAnswers.fromJson(qJson);
      }
    } catch (_) {}

    try {
      final list = await api.listAssessments();
      if (list.isNotEmpty) {
        assessments = list
            .whereType<Map<String, dynamic>>()
            .map(
              (item) => HairAssessment.fromJson(
                item,
                resolveUrl: api.resolveMediaUrl,
              ),
            )
            .toList();
      }
    } catch (_) {}

    try {
      final plan = await api.getCarePlan();
      if (plan['morning'] is Map<String, dynamic>) {
        careRoutines['morning'] = CareRoutine.fromJson(plan['morning'] as Map<String, dynamic>);
      }
      if (plan['evening'] is Map<String, dynamic>) {
        careRoutines['evening'] = CareRoutine.fromJson(plan['evening'] as Map<String, dynamic>);
      }
      if (plan['weekly'] is Map<String, dynamic>) {
        careRoutines['weekly'] = CareRoutine.fromJson(plan['weekly'] as Map<String, dynamic>);
      }
    } catch (_) {}

    try {
      final list = await api.fetchProducts();
      if (list.isNotEmpty) {
        products = list
            .whereType<Map<String, dynamic>>()
            .map(HairProduct.fromJson)
            .toList();
      }
    } catch (_) {}

    try {
      final list = await api.listSpecialists();
      if (list.isNotEmpty) {
        specialists = list
            .whereType<Map<String, dynamic>>()
            .map(SpecialistDoctor.fromJson)
            .toList();
      }
    } catch (_) {}

    try {
      final list = await api.listConsultations();
      if (list.isNotEmpty) {
        bookings = list
            .whereType<Map<String, dynamic>>()
            .map(ConsultationBooking.fromJson)
            .toList();
      }
    } catch (_) {}

    try {
      final list = await api.listAssistantMessages();
      if (list.isNotEmpty) {
        messages = list
            .whereType<Map<String, dynamic>>()
            .map(AssistantChatMessage.fromJson)
            .toList();
      }
    } catch (_) {}

    try {
      final list = await api.listNotifications();
      if (list.isNotEmpty) {
        notifications = list
            .whereType<Map<String, dynamic>>()
            .map(AppNotificationItem.fromJson)
            .toList();
      }
    } catch (_) {}

    notifyListeners();
  }

  Future<void> logout() async {
    _token = null;
    api.setToken(null);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    notifyListeners();
  }

  Future<void> saveProfile(UserProfile updated) async {
    profile = updated;
    notifyListeners();
    if (hasValidJwt) {
      try {
        await api.updateProfile(updated.toProfileUpdateJson());
      } catch (_) {
        // Offline / local fallback preserves UI continuity when backend is unreachable.
      }
    }
  }

  Future<void> saveQuestionnaire(QuestionnaireAnswers answers) async {
    questionnaire = answers;
    notifyListeners();
    if (hasValidJwt) {
      try {
        await api.submitQuestionnaire(answers.toJson());
      } catch (_) {}
    }
  }

  void setCapturedImage(
    String? path, {
    Uint8List? bytes,
    String? name,
  }) {
    selectedCapturedImagePath = path;
    selectedCapturedImageBytes = bytes;
    selectedCapturedImageName = name;
    notifyListeners();
  }

  Future<HairAssessment> createNewAssessment() async {
    final nextIndex = assessments.length + 1;
    final title = 'Crown Check #$nextIndex';

    if (hasValidJwt) {
      try {
        var imageUrl = HairWiseAssets.scalpSampleAfter;
        final bytes = selectedCapturedImageBytes;
        if (bytes != null && bytes.isNotEmpty) {
          imageUrl = await api.uploadScalpImageBytes(
            bytes,
            filename: selectedCapturedImageName ?? 'scalp.jpg',
          );
        }
        final createdJson = await api.createAssessment(
          title: title,
          imageUrl: imageUrl,
          notes: personalNotes,
        );
        final created = HairAssessment.fromJson(
          createdJson,
          resolveUrl: api.resolveMediaUrl,
        );
        assessments = [created, ...assessments];
        notifyListeners();
        return created;
      } catch (_) {}
    }

    final created = HairAssessment(
      id: nextIndex,
      title: title,
      dateLabel: '04 Dec 2026',
      imageUrl: HairWiseAssets.scalpSampleAfter,
      patternLabel: 'Mild Crown Thinning Pattern',
      confidencePct: 84,
      summary:
          'Visible scalp spacing around the crown is slightly wider than surrounding density, with minimal signs of surface flaking.',
      observations: const [
        'Early-stage thinning pattern at crown',
        'Scalp surface appears calm without visible redness',
      ],
      subtitle: 'Mild crown thinning • Calm scalp surface',
    );
    assessments = [created, ...assessments];
    notifyListeners();
    return created;
  }

  Future<void> updateNotes(String notes) async {
    personalNotes = notes;
    notifyListeners();
    if (hasValidJwt && assessments.isNotEmpty) {
      try {
        await api.updateAssessmentNotes(assessments.first.id, notes);
      } catch (_) {}
    }
  }

  void toggleFavorite(int productId) {
    products = products
        .map((p) => p.id == productId ? p.copyWith(isFavorite: !p.isFavorite) : p)
        .toList();
    notifyListeners();
    if (hasValidJwt) {
      api.toggleProductFavorite(productId).catchError((_) => false);
    }
  }

  void addToBag() {
    bagCount += 1;
    notifyListeners();
  }

  Future<void> bookSlot({
    required SpecialistDoctor specialist,
    required String slotDate,
    required String slotTime,
  }) async {
    final booking = ConsultationBooking(
      id: bookings.length + 1,
      specialistId: specialist.id,
      specialistName: specialist.name,
      slotDate: '$slotDate 2026',
      slotTime: slotTime,
      mode: 'Video Consultation',
      status: 'Confirmed',
    );
    bookings = [booking, ...bookings];
    notifications = [
      AppNotificationItem(
        id: notifications.length + 1,
        title: 'Appointment Update',
        body:
            'Your video consultation with ${specialist.name} on $slotDate at $slotTime is confirmed.',
        timeLabel: 'Just now',
        iconName: 'event_available',
        isRead: false,
      ),
      ...notifications,
    ];
    notifyListeners();

    if (hasValidJwt) {
      try {
        await api.bookConsultation(
          specialistId: specialist.id,
          slotDate: '$slotDate 2026',
          slotTime: slotTime,
        );
      } catch (_) {}
    }
  }

  Future<void> sendChatMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    messages = [...messages, AssistantChatMessage(sender: 'user', message: trimmed)];
    notifyListeners();

    if (hasValidJwt) {
      try {
        final res = await api.sendAssistantMessage(trimmed);
        if (res.length >= 2) {
          final reply = res[1] as Map<String, dynamic>;
          messages = [
            ...messages,
            AssistantChatMessage(
              sender: 'assistant',
              message: (reply['message'] ?? '').toString(),
            ),
          ];
          notifyListeners();
          return;
        }
      } catch (_) {}
    }

    final lower = trimmed.toLowerCase();
    final reply = lower.contains('thin')
        ? 'Early crown thinning can relate to stress, sleep, nutrition, and genetics. Consistent evening serum use and 14-day photo check-ins help track trends.'
        : lower.contains('habit')
            ? 'Healthy scalp habits include lukewarm rinses, 2.5–3L hydration, 7–8 hours of sleep, and a gentle 3-minute scalp massage.'
            : 'For ${questionnaire.dandruffDryness.toLowerCase()} dryness and ${questionnaire.primaryConcern.toLowerCase()}, washing ${questionnaire.washFrequency} with a gentle cleanser supports scalp balance. (Educational guidance only.)';

    messages = [...messages, AssistantChatMessage(sender: 'assistant', message: reply)];
    notifyListeners();
  }

  void markNotificationRead(int id) {
    notifications = notifications
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
    notifyListeners();
    if (hasValidJwt) {
      api.markNotificationRead(id).catchError((_) => <String, dynamic>{});
    }
  }
}
