import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'assessment_capture_screen.dart';
import 'hairwise_assistant_alerts_screen.dart';
import 'personalised_care_plan_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  final ValueChanged<int> onSwitchTab;

  const HomeDashboardScreen({super.key, required this.onSwitchTab});

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);
    final latest =
        state.assessments.isNotEmpty ? state.assessments.first : null;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.gutterLg,
          AppSpacing.pageMargin,
          AppSpacing.gutterXl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Greeting Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => onSwitchTab(4),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primaryContainer,
                              width: 2,
                            ),
                          ),
                          child: const HairWiseImage(
                            imageUrl: AppImages.avatarSatyam,
                            width: 44,
                            height: 44,
                            borderRadius: BorderRadius.all(
                              Radius.circular(AppRadii.full),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, ${state.fullName}!',
                              style: AppTypography.headlineSm(),
                            ),
                            Text(
                              "Let's take care of your hair today.",
                              style: AppTypography.bodySm(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const HairWiseAssistantAlertsScreen(
                          initialTab: 1,
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(AppRadii.full),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.notifications_outlined,
                          size: 22,
                          color: AppColors.onSurface,
                        ),
                        Positioned(
                          top: 10,
                          right: 11,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Traya-Inspired Hero Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppRadii.xl),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterXs,
                                vertical: AppSpacing.gutter2xs,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryContainer,
                                borderRadius:
                                    BorderRadius.circular(AppRadii.full),
                              ),
                              child: Text(
                                'AI Scalp Check',
                                style: AppTypography.labelSm(
                                  color: AppColors.onPrimaryContainer,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterXs),
                            Text(
                              'Your Hair Health Journey',
                              style: AppTypography.headlineMd(
                                color: AppColors.onPrimary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterXs),
                            Text(
                              'Upload a scalp photo for an AI-assisted density & pattern check.',
                              style: AppTypography.bodySm(
                                color: AppColors.primaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadii.lg),
                          border: Border.all(color: AppColors.primaryContainer),
                        ),
                        child: const HairWiseImage(
                          imageUrl: AppImages.onboardingScan,
                          width: 76,
                          height: 76,
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppRadii.lg),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AssessmentCaptureScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surface,
                      foregroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadii.full),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.photo_camera_outlined, size: 20),
                        SizedBox(width: AppSpacing.gutterXs),
                        Text('Start New Assessment'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Hair Health Overview
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hair Health Overview',
                            style: AppTypography.titleMd(),
                          ),
                          Text(
                            'Latest: ${latest?.dateLabel ?? '28 Nov 2026'}',
                            style: AppTypography.monoSm(),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterSm,
                          vertical: AppSpacing.gutter2xs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(AppRadii.full),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle_outline,
                              size: 16,
                              color: AppColors.onPrimaryContainer,
                            ),
                            const SizedBox(width: AppSpacing.gutter2xs),
                            Text(
                              'Completed',
                              style: AppTypography.labelSm(
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.gutterSm),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Row(
                      children: [
                        const HairWiseImage(
                          imageUrl: AppImages.scalpSampleAfter,
                          width: 48,
                          height: 48,
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppRadii.md),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: Text(
                            'Mild crown thinning pattern noted. Staying consistent with your evening routine supports scalp comfort.',
                            style: AppTypography.bodySm(
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Quick Actions (2x2)
            Text('Quick Actions', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterSm),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.gutterSm,
              crossAxisSpacing: AppSpacing.gutterSm,
              childAspectRatio: 1.7,
              children: [
                _QuickActionTile(
                  icon: Icons.center_focus_strong,
                  label: 'New Assessment',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const AssessmentCaptureScreen(),
                      ),
                    );
                  },
                ),
                _QuickActionTile(
                  icon: Icons.show_chart,
                  label: 'View Progress',
                  onTap: () => onSwitchTab(1),
                ),
                _QuickActionTile(
                  icon: Icons.shopping_bag_outlined,
                  label: 'Explore Products',
                  onTap: () => onSwitchTab(2),
                ),
                _QuickActionTile(
                  icon: Icons.medical_services_outlined,
                  label: 'Consult Expert',
                  onTap: () => onSwitchTab(3),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Today's Hair Care
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Today's Hair Care", style: AppTypography.titleMd()),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  const PersonalisedCarePlanScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Full Plan',
                          style:
                              AppTypography.labelMd(color: AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PersonalisedCarePlanScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.gutterSm),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.wb_sunny_outlined,
                            size: 20,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Gentle Scalp Cleanse + Hydration',
                                  style: AppTypography.labelMd(),
                                ),
                                Text(
                                  '2.5L water goal & evening peptide serum',
                                  style: AppTypography.bodySm(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.only(top: AppSpacing.gutterXs),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: AppColors.outlineVariant),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent: Assessment saved (28 Nov)',
                          style: AppTypography.bodySm(),
                        ),
                        GestureDetector(
                          onTap: () => onSwitchTab(1),
                          child: Text(
                            'Timeline',
                            style:
                                AppTypography.labelSm(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Ask HairWise AI Assistant Banner
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadii.lg),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Have a question about your hair?',
                          style: AppTypography.titleSm(
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        Text(
                          'Educational guidance, 24/7',
                          style: AppTypography.bodySm(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const HairWiseAssistantAlertsScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(AppRadii.full),
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterMd,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadii.full),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            size: 16,
                            color: AppColors.onPrimary,
                          ),
                          const SizedBox(width: AppSpacing.gutter2xs),
                          Text(
                            'Ask HairWise AI',
                            style: AppTypography.labelSm(
                              color: AppColors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.gutterMd),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 20, color: AppColors.primary),
            ),
            Text(label, style: AppTypography.titleSm()),
          ],
        ),
      ),
    );
  }
}
