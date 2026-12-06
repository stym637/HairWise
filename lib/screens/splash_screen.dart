import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1600), _navigateNext);
  }

  void _navigateNext() {
    if (!mounted) return;
    final state = HairWiseScope.of(context);
    final target = state.isAuthenticated
        ? HairWiseRoutes.mainShell
        : HairWiseRoutes.onboarding;
    Navigator.of(context).pushReplacementNamed(target);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HairWiseScreenFrame(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HairWiseSpacing.pageMargin,
          vertical: HairWiseSpacing.gutterXl,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(height: 24),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: HairWiseColors.primaryContainer,
                    borderRadius: BorderRadius.circular(HairWiseRadii.xl),
                    border: Border.all(color: HairWiseColors.outlineVariant),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0D000000),
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: const HairWiseLeafMark(size: 48),
                ),
                const SizedBox(height: HairWiseSpacing.gutterLg),
                Text(
                  'HairWise',
                  style: HairWiseTypography.displayLgMobile,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 260),
                  child: Text(
                    'Understand Your Hair. Care With Confidence.',
                    style: HairWiseTypography.bodyMd,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterLg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 140,
                    height: 4,
                    decoration: BoxDecoration(
                      color: HairWiseColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(HairWiseRadii.full),
                    ),
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: 0.66,
                      child: Container(
                        decoration: BoxDecoration(
                          color: HairWiseColors.primary,
                          borderRadius: BorderRadius.circular(HairWiseRadii.full),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Text(
                    'AI-Assisted Hair Health Companion',
                    style: HairWiseTypography.labelSm,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
