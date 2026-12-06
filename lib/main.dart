import 'package:material_ui/material_ui.dart';

import 'routes/hairwise_routes.dart';
import 'screens/ai_analysis_results_screen.dart';
import 'screens/assessment_capture_screen.dart';
import 'screens/assistant_alerts_screen.dart';
import 'screens/care_plan_screen.dart';
import 'screens/hair_questionnaire_screen.dart';
import 'screens/login_reset_screen.dart';
import 'screens/main_shell_screen.dart';
import 'screens/mobile_register_otp_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_setup_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'state/hairwise_scope.dart';
import 'theme/hairwise_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = HairWiseAppState();
  await appState.restoreSession();
  runApp(HairWiseApp(state: appState));
}

class HairWiseApp extends StatelessWidget {
  const HairWiseApp({super.key, required this.state});

  final HairWiseAppState state;

  @override
  Widget build(BuildContext context) {
    return HairWiseScope(
      state: state,
      child: MaterialApp(
        title: 'HairWise',
        debugShowCheckedModeBanner: false,
        theme: HairWiseTheme.light(),
        initialRoute: HairWiseRoutes.splash,
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case HairWiseRoutes.splash:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
            case HairWiseRoutes.onboarding:
              return MaterialPageRoute(builder: (_) => const OnboardingScreen());
            case HairWiseRoutes.welcome:
              return MaterialPageRoute(builder: (_) => const WelcomeScreen());
            case HairWiseRoutes.mobileRegisterOtp:
              return MaterialPageRoute(
                builder: (_) => const MobileRegisterOtpScreen(),
              );
            case HairWiseRoutes.loginReset:
              return MaterialPageRoute(builder: (_) => const LoginResetScreen());
            case HairWiseRoutes.profileSetup:
              return MaterialPageRoute(
                builder: (_) => const ProfileSetupScreen(),
              );
            case HairWiseRoutes.hairQuestionnaire:
              return MaterialPageRoute(
                builder: (_) => const HairQuestionnaireScreen(),
              );
            case HairWiseRoutes.mainShell:
              final tab = settings.arguments is int ? settings.arguments as int : 0;
              return MaterialPageRoute(
                builder: (_) => MainShellScreen(initialTab: tab),
              );
            case HairWiseRoutes.assessmentCapture:
              return MaterialPageRoute(
                builder: (_) => const AssessmentCaptureScreen(),
              );
            case HairWiseRoutes.aiAnalysisResults:
              return MaterialPageRoute(
                builder: (_) => const AiAnalysisResultsScreen(),
              );
            case HairWiseRoutes.carePlan:
              return MaterialPageRoute(builder: (_) => const CarePlanScreen());
            case HairWiseRoutes.assistantAlerts:
              final tab = settings.arguments is int ? settings.arguments as int : 0;
              return MaterialPageRoute(
                builder: (_) => AssistantAlertsScreen(initialTab: tab),
              );
            default:
              return MaterialPageRoute(builder: (_) => const SplashScreen());
          }
        },
      ),
    );
  }
}
