import 'package:material_ui/material_ui.dart';
import 'screens/splash_screen.dart';
import 'state/hairwise_state.dart';
import 'theme/hairwise_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HairWiseApp());
}

class HairWiseApp extends StatefulWidget {
  const HairWiseApp({super.key});

  @override
  State<HairWiseApp> createState() => _HairWiseAppState();
}

class _HairWiseAppState extends State<HairWiseApp> {
  final HairWiseState _state = HairWiseState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HairWiseScope(
      state: _state,
      child: MaterialApp(
        title: 'HairWise',
        debugShowCheckedModeBanner: false,
        theme: HairWiseTheme.light,
        home: const SplashScreen(),
      ),
    );
  }
}
