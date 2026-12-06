import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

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
            Padding(
              padding: const EdgeInsets.only(top: HairWiseSpacing.gutterMd),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: HairWiseColors.primary,
                      borderRadius: BorderRadius.circular(HairWiseRadii.md),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.spa,
                      size: 20,
                      color: HairWiseColors.onPrimary,
                    ),
                  ),
                  const SizedBox(width: HairWiseSpacing.gutterXs),
                  Text('HairWise', style: HairWiseTypography.headlineMd),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
                        decoration: BoxDecoration(
                          color: HairWiseColors.primaryContainer,
                          borderRadius: BorderRadius.circular(HairWiseRadii.xl),
                        ),
                        child: Column(
                          children: [
                            const HairWiseNetworkImage(
                              url: HairWiseAssets.onboardingScan,
                              height: 200,
                              width: double.infinity,
                              borderRadius: HairWiseRadii.lg,
                            ),
                            const SizedBox(height: HairWiseSpacing.gutterMd),
                            Text(
                              'Personalised Hair Care, Guided by AI',
                              style: HairWiseTypography.headlineLgMobile.copyWith(
                                color: HairWiseColors.onPrimaryContainer,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: HairWiseSpacing.gutterXs),
                            Text(
                              'Take a quick hair and scalp assessment, build a daily care plan, and track your progress at your own pace.',
                              style: HairWiseTypography.bodyMd,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: HairWiseSpacing.gutterLg),
                      Row(
                        children: const [
                          Expanded(
                            child: _WelcomeFeatureTile(
                              icon: Icons.photo_camera,
                              label: 'Scalp Scan',
                            ),
                          ),
                          SizedBox(width: HairWiseSpacing.gutterXs),
                          Expanded(
                            child: _WelcomeFeatureTile(
                              icon: Icons.checklist,
                              label: 'Daily Plan',
                            ),
                          ),
                          SizedBox(width: HairWiseSpacing.gutterXs),
                          Expanded(
                            child: _WelcomeFeatureTile(
                              icon: Icons.insights,
                              label: 'Track Growth',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterMd),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context)
                        .pushNamed(HairWiseRoutes.mobileRegisterOtp),
                    child: const Text('Sign Up with Mobile'),
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  OutlinedButton(
                    onPressed: () =>
                        Navigator.of(context).pushNamed(HairWiseRoutes.loginReset),
                    child: const Text('Log In'),
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Text(
                    'Educational hair-health guidance • Not a medical diagnosis',
                    style: HairWiseTypography.bodySm,
                    textAlign: TextAlign.center,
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

class _WelcomeFeatureTile extends StatelessWidget {
  const _WelcomeFeatureTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(HairWiseSpacing.gutterSm),
      decoration: BoxDecoration(
        color: HairWiseColors.surface,
        borderRadius: BorderRadius.circular(HairWiseRadii.md),
        border: Border.all(color: HairWiseColors.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: HairWiseColors.primary),
          const SizedBox(height: HairWiseSpacing.gutter2xs),
          Text(
            label,
            style: HairWiseTypography.labelSm.copyWith(
              color: HairWiseColors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
