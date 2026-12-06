import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    required this.onSwitchTab,
  });

  final ValueChanged<int> onSwitchTab;

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);
    final hasUnread = state.notifications.any((n) => !n.isRead);
    final latest = state.assessments.isNotEmpty ? state.assessments.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterLg,
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // TOP GREETING HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => onSwitchTab(4),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: HairWiseColors.primaryContainer,
                            width: 2,
                          ),
                        ),
                        child: const HairWiseNetworkImage(
                          url: HairWiseAssets.avatarSatyam,
                          width: 44,
                          height: 44,
                          borderRadius: HairWiseRadii.full,
                        ),
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, ${state.profile.fullName}!',
                            overflow: TextOverflow.ellipsis,
                            style: HairWiseTypography.headlineSm,
                          ),
                          Text(
                            "Let's take care of your hair today.",
                            overflow: TextOverflow.ellipsis,
                            style: HairWiseTypography.bodySm,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: HairWiseSpacing.gutterXs),
              InkWell(
                onTap: () => Navigator.of(context).pushNamed(
                  HairWiseRoutes.assistantAlerts,
                  arguments: 1,
                ),
                borderRadius: BorderRadius.circular(HairWiseRadii.full),
                child: Stack(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: HairWiseColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(color: HairWiseColors.outlineVariant),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.notifications_none,
                        size: 22,
                        color: HairWiseColors.onSurface,
                      ),
                    ),
                    if (hasUnread)
                      Positioned(
                        top: 10,
                        right: 11,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: HairWiseColors.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // TRAYA-INSPIRED HERO CARD
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            decoration: BoxDecoration(
              color: HairWiseColors.primary,
              borderRadius: BorderRadius.circular(HairWiseRadii.xl),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HairWiseSpacing.gutterXs,
                              vertical: HairWiseSpacing.gutter2xs,
                            ),
                            decoration: BoxDecoration(
                              color: HairWiseColors.primaryContainer,
                              borderRadius:
                                  BorderRadius.circular(HairWiseRadii.full),
                            ),
                            child: Text(
                              'AI Scalp Check',
                              style: HairWiseTypography.labelSm.copyWith(
                                color: HairWiseColors.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const SizedBox(height: HairWiseSpacing.gutterXs),
                          Text(
                            'Your Hair Health Journey',
                            style: HairWiseTypography.headlineMd.copyWith(
                              color: HairWiseColors.onPrimary,
                            ),
                          ),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          Text(
                            'Upload a scalp photo for an AI-assisted density & pattern check.',
                            style: HairWiseTypography.bodySm.copyWith(
                              color: HairWiseColors.primaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterMd),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(HairWiseRadii.lg),
                        border:
                            Border.all(color: HairWiseColors.primaryContainer),
                      ),
                      child: const HairWiseNetworkImage(
                        url: HairWiseAssets.onboardingScan,
                        width: 76,
                        height: 76,
                        borderRadius: HairWiseRadii.lg,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.of(context)
                        .pushNamed(HairWiseRoutes.assessmentCapture),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: HairWiseColors.surface,
                      foregroundColor: HairWiseColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(HairWiseRadii.full),
                      ),
                    ),
                    icon: const Icon(Icons.photo_camera, size: 20),
                    label: const Text('Start New Assessment'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // HAIR HEALTH OVERVIEW
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hair Health Overview',
                              overflow: TextOverflow.ellipsis,
                              style: HairWiseTypography.titleMd,
                            ),
                            Text(
                              'Latest: ${latest?.dateLabel ?? '28 Nov 2026'}',
                              overflow: TextOverflow.ellipsis,
                              style: HairWiseTypography.monoSm,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: HairWiseSpacing.gutterXs),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: HairWiseSpacing.gutterSm,
                          vertical: HairWiseSpacing.gutter2xs,
                        ),
                        decoration: BoxDecoration(
                          color: HairWiseColors.primaryContainer,
                          borderRadius:
                              BorderRadius.circular(HairWiseRadii.full),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              size: 16,
                              color: HairWiseColors.onPrimaryContainer,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Completed',
                              style: HairWiseTypography.labelSm.copyWith(
                                color: HairWiseColors.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.all(HairWiseSpacing.gutterSm),
                    decoration: BoxDecoration(
                      color: HairWiseColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(HairWiseRadii.md),
                    ),
                    child: Row(
                      children: [
                        const HairWiseNetworkImage(
                          url: HairWiseAssets.scalpSampleAfter,
                          width: 48,
                          height: 48,
                          borderRadius: HairWiseRadii.md,
                        ),
                        const SizedBox(width: HairWiseSpacing.gutterSm),
                        Expanded(
                          child: Text(
                            'Mild crown thinning pattern noted. Staying consistent with your evening routine supports scalp comfort.',
                            style: HairWiseTypography.bodySm.copyWith(
                              color: HairWiseColors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // QUICK ACTIONS (2x2)
          Text('Quick Actions', style: HairWiseTypography.titleMd),
          const SizedBox(height: HairWiseSpacing.gutterSm),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: HairWiseSpacing.gutterSm,
            crossAxisSpacing: HairWiseSpacing.gutterSm,
            childAspectRatio: 1.45,
            children: [
              _QuickActionCard(
                icon: Icons.center_focus_strong,
                title: 'New Assessment',
                onTap: () => Navigator.of(context)
                    .pushNamed(HairWiseRoutes.assessmentCapture),
              ),
              _QuickActionCard(
                icon: Icons.insights,
                title: 'View Progress',
                onTap: () => onSwitchTab(1),
              ),
              _QuickActionCard(
                icon: Icons.shopping_bag,
                title: 'Explore Products',
                onTap: () => onSwitchTab(2),
              ),
              _QuickActionCard(
                icon: Icons.medical_services,
                title: 'Consult Expert',
                onTap: () => onSwitchTab(3),
              ),
            ],
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // TODAY'S HAIR CARE
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Today's Hair Care",
                          overflow: TextOverflow.ellipsis,
                          style: HairWiseTypography.titleMd,
                        ),
                      ),
                      const SizedBox(width: HairWiseSpacing.gutterXs),
                      GestureDetector(
                        onTap: () => Navigator.of(context)
                            .pushNamed(HairWiseRoutes.carePlan),
                        child: Text(
                          'Full Plan',
                          style: HairWiseTypography.labelMd.copyWith(
                            color: HairWiseColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.all(HairWiseSpacing.gutterSm),
                    decoration: BoxDecoration(
                      color: HairWiseColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(HairWiseRadii.md),
                      border: Border.all(color: HairWiseColors.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.wb_sunny_outlined,
                          size: 20,
                          color: HairWiseColors.primary,
                        ),
                        const SizedBox(width: HairWiseSpacing.gutterSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Gentle Scalp Cleanse + Hydration',
                                style: HairWiseTypography.labelMd,
                              ),
                              Text(
                                '2.5L water goal & evening peptide serum',
                                style: HairWiseTypography.bodySm,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.only(top: HairWiseSpacing.gutterXs),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: HairWiseColors.outlineVariant),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            'Recent: Assessment saved (28 Nov)',
                            overflow: TextOverflow.ellipsis,
                            style: HairWiseTypography.bodySm,
                          ),
                        ),
                        const SizedBox(width: HairWiseSpacing.gutterXs),
                        GestureDetector(
                          onTap: () => onSwitchTab(1),
                          child: Text(
                            'Timeline',
                            style: HairWiseTypography.labelSm.copyWith(
                              color: HairWiseColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // ASK HAIRWISE AI ASSISTANT
          Container(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            decoration: BoxDecoration(
              color: HairWiseColors.primaryContainer,
              borderRadius: BorderRadius.circular(HairWiseRadii.lg),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Have a question about your hair?',
                        style: HairWiseTypography.titleSm.copyWith(
                          color: HairWiseColors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Educational guidance, 24/7',
                        style: HairWiseTypography.bodySm,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HairWiseSpacing.gutterSm),
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed(
                    HairWiseRoutes.assistantAlerts,
                    arguments: 0,
                  ),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(
                      horizontal: HairWiseSpacing.gutterMd,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(HairWiseRadii.full),
                    ),
                  ),
                  icon: const Icon(Icons.auto_awesome, size: 16),
                  label: const Text('Ask HairWise AI'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HairWiseRadii.lg),
      child: Container(
        padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
        decoration: BoxDecoration(
          color: HairWiseColors.surface,
          borderRadius: BorderRadius.circular(HairWiseRadii.lg),
          border: Border.all(color: HairWiseColors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: HairWiseColors.primaryContainer,
                borderRadius: BorderRadius.circular(HairWiseRadii.md),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 20, color: HairWiseColors.primary),
            ),
            const SizedBox(height: HairWiseSpacing.gutterXs),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: HairWiseTypography.titleSm,
            ),
          ],
        ),
      ),
    );
  }
}
