import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hairwise/main.dart';
import 'package:hairwise/models/hairwise_models.dart';
import 'package:hairwise/screens/assistant_alerts_screen.dart';
import 'package:hairwise/screens/main_shell_screen.dart';
import 'package:hairwise/screens/profile_setup_screen.dart';
import 'package:hairwise/services/api_client.dart';
import 'package:hairwise/state/app_state.dart';
import 'package:hairwise/state/hairwise_scope.dart';
import 'package:hairwise/theme/hairwise_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('HairWiseApiClient resolves relative /uploads media URLs', () {
    final client = HairWiseApiClient(baseUrl: 'http://10.0.2.2:8000/api/v1');
    expect(
      client.resolveMediaUrl('/uploads/user_1/scalp.png'),
      'http://10.0.2.2:8000/uploads/user_1/scalp.png',
    );
    expect(
      client.resolveMediaUrl('https://cdn.example.com/a.png'),
      'https://cdn.example.com/a.png',
    );
  });

  test('HairWiseAppState syncs profile and assessments when JWT is set', () async {
    final mockHttp = MockClient((request) async {
      final path = request.url.path;
      if (path.endsWith('/profile')) {
        return http.Response(
          jsonEncode({
            'user': {
              'id': 7,
              'country_code': '+977',
              'mobile_number': '9999988888',
              'full_name': 'Aarav',
              'age': 28,
              'gender': 'Male',
              'location': 'Pune',
              'reminders_enabled': true,
            },
            'lifestyle': {
              'sleep_hours': 8,
              'stress_level': 'Low',
              'diet_pattern': 'Balanced',
              'water_intake': '2-3 Litres',
              'exercise_frequency': 'Daily',
            },
            'hair_profile': {
              'hair_type': 'Wavy',
              'texture': 'Medium',
              'length': 'Medium',
              'current_routine': 'Gentle shampoo',
            },
          }),
          200,
        );
      }
      if (path.endsWith('/assessments')) {
        return http.Response(
          jsonEncode([
            {
              'id': 11,
              'title': 'Crown Check #11',
              'image_url': '/uploads/user_7/check.png',
              'pattern_label': 'Balanced Crown Density',
              'confidence_pct': 90,
              'summary': 'Healthy spacing.',
              'observations': ['Calm scalp surface'],
              'assessed_at': '2026-12-04T10:00:00',
            },
          ]),
          200,
        );
      }
      if (path.endsWith('/care-plan')) {
        return http.Response(
          jsonEncode({
            'morning': {'title': 'M', 'subtitle': 'MS', 'detail': 'MD'},
            'evening': {'title': 'E', 'subtitle': 'ES', 'detail': 'ED'},
            'weekly': {'title': 'W', 'subtitle': 'WS', 'detail': 'WD'},
            'updated_at': '2026-12-04T10:00:00',
          }),
          200,
        );
      }
      if (path.endsWith('/products') ||
          path.endsWith('/specialists') ||
          path.endsWith('/consultations') ||
          path.endsWith('/assistant/messages') ||
          path.endsWith('/notifications')) {
        return http.Response('[]', 200);
      }
      return http.Response('null', 200);
    });

    final api = HairWiseApiClient(
      baseUrl: 'http://localhost:8000/api/v1',
      httpClient: mockHttp,
    );
    final state = HairWiseAppState(apiClient: api);
    await state.setAuthSession('jwt.token.value');

    expect(state.hasValidJwt, isTrue);
    expect(state.profile.fullName, 'Aarav');
    expect(state.profile.hairType, 'Wavy');
    expect(state.assessments.first.id, 11);
    expect(
      state.assessments.first.imageUrl,
      'http://localhost:8000/uploads/user_7/check.png',
    );
  });

  testWidgets('SplashScreen renders HairWise branding cleanly', (tester) async {
    final state = HairWiseAppState();
    await tester.pumpWidget(HairWiseApp(state: state));
    expect(find.text('HairWise'), findsOneWidget);
    expect(find.text('Understand Your Hair. Care With Confidence.'), findsOneWidget);
    // Advance past SplashScreen 1600ms timer so no pending timer remains.
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
  });

  testWidgets('MainShellScreen switches tabs and AssistantAlertsScreen renders', (tester) async {
    final state = HairWiseAppState();
    await tester.pumpWidget(
      HairWiseScope(
        state: state,
        child: MaterialApp(
          theme: HairWiseTheme.light(),
          home: const MainShellScreen(),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Your Progress'), findsOneWidget);

    await tester.pumpWidget(
      HairWiseScope(
        state: state,
        child: MaterialApp(
          theme: HairWiseTheme.light(),
          home: const AssistantAlertsScreen(),
        ),
      ),
    );
    expect(find.text('HairWise AI'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
  });

  testWidgets('ProfileSetupScreen navigates through all 3 steps with backend values',
      (tester) async {
    final state = HairWiseAppState();
    state.profile = UserProfile.fromProfileJson({
      'user': {'id': 1, 'country_code': '+977', 'mobile_number': '9841234567'},
      'lifestyle': {
        'sleep_hours': 7,
        'stress_level': 'Moderate',
        'diet_pattern': 'Balanced',
        'water_intake': '2-3 Litres',
        'exercise_frequency': '2-3x / wk',
      },
      'hair_profile': {
        'hair_type': 'Straight',
        'texture': 'Medium',
        'length': 'Short',
        'current_routine': '',
      },
    });

    await tester.pumpWidget(
      HairWiseScope(
        state: state,
        child: MaterialApp(
          theme: HairWiseTheme.light(),
          home: const ProfileSetupScreen(),
        ),
      ),
    );

    expect(find.text('Personal Details'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Lifestyle Habits'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Your Hair Profile'), findsOneWidget);
  });
}
