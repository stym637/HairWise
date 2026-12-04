import 'package:material_ui/material_ui.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'home_dashboard_screen.dart';
import 'products_discovery_screen.dart';
import 'professional_consultation_screen.dart';
import 'profile_settings_screen.dart';
import 'progress_comparison_screen.dart';

class MainShellScreen extends StatefulWidget {
  final int initialTab;

  const MainShellScreen({super.key, this.initialTab = 0});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  late int _currentTab;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialTab;
  }

  void _switchTab(int index) {
    setState(() => _currentTab = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboardScreen(onSwitchTab: _switchTab),
      const ProgressComparisonScreen(),
      const ProductsDiscoveryScreen(),
      const ProfessionalConsultationScreen(),
      const ProfileSettingsScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: MobileFrame(
        child: IndexedStack(
          index: _currentTab,
          children: pages,
        ),
      ),
      bottomNavigationBar: MobileFrame(
        backgroundColor: AppColors.surface,
        child: HairWiseBottomNav(
          currentIndex: _currentTab,
          onTap: _switchTab,
        ),
      ),
    );
  }
}
