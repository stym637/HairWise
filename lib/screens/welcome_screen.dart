import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'login_reset_screen.dart';
import 'mobile_register_otp_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: MobileFrame(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.gutterXl,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Brand Header
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.gutterMd),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.spa,
                          size: 20,
                          color: AppColors.onPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterXs),
                      Text('HairWise', style: AppTypography.headlineMd()),
                    ],
                  ),
                ),

                // Center Hero & 3 Feature Tiles
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.gutterLg,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.gutterLg),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer,
                            borderRadius: BorderRadius.circular(AppRadii.xl),
                          ),
                          child: Column(
                            children: [
                              const HairWiseImage(
                                imageUrl: AppImages.onboardingScan,
                                height: 200,
                                width: double.infinity,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(AppRadii.lg),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              Text(
                                'Personalised Hair Care, Guided by AI',
                                textAlign: TextAlign.center,
                                style: AppTypography.headlineLgMobile(
                                  color: AppColors.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterXs),
                              Text(
                                'Take a quick hair and scalp assessment, build a daily care plan, and track your progress at your own pace.',
                                textAlign: TextAlign.center,
                                style: AppTypography.bodyMd(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterLg),
                        const Row(
                          children: [
                            Expanded(
                              child: _FeatureTile(
                                icon: Icons.photo_camera_outlined,
                                label: 'Scalp Scan',
                              ),
                            ),
                            SizedBox(width: AppSpacing.gutterXs),
                            Expanded(
                              child: _FeatureTile(
                                icon: Icons.checklist_rounded,
                                label: 'Daily Plan',
                              ),
                            ),
                            SizedBox(width: AppSpacing.gutterXs),
                            Expanded(
                              child: _FeatureTile(
                                icon: Icons.trending_up_rounded,
                                label: 'Track Growth',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Footer CTAs
                Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const MobileRegisterOtpScreen(),
                          ),
                        );
                      },
                      child: const Text('Sign Up with Mobile'),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const LoginResetScreen(),
                          ),
                        );
                      },
                      child: const Text('Log In'),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Text(
                      'Educational hair-health guidance • Not a medical diagnosis',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodySm(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterSm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: AppSpacing.gutter2xs),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.labelSm(),
          ),
        ],
      ),
    );
  }
}
