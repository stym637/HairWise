import 'package:material_ui/material_ui.dart';

import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_bottom_nav.dart';
import 'consultation_screen.dart';
import 'home_dashboard_screen.dart';
import 'products_discovery_screen.dart';
import 'profile_settings_screen.dart';
import 'progress_comparison_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  late int _currentTab;

  @override
  void initState() {
    super.initState();
    _currentTab = widget.initialTab.clamp(0, 4);
  }

  void _selectTab(int idx) {
    setState(() => _currentTab = idx);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboardScreen(onSwitchTab: _selectTab),
      const ProgressComparisonScreen(),
      const ProductsDiscoveryScreen(),
      const ConsultationScreen(),
      const ProfileSettingsScreen(),
    ];

    return Scaffold(
      backgroundColor: HairWiseColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: IndexedStack(
              index: _currentTab,
              children: pages,
            ),
          ),
        ),
      ),
      bottomNavigationBar: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: HairWiseBottomNav(
            currentIndex: _currentTab,
            onSelect: _selectTab,
          ),
        ),
      ),
    );
  }
}
