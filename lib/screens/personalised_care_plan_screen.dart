import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'main_shell_screen.dart';

class PersonalisedCarePlanScreen extends StatefulWidget {
  const PersonalisedCarePlanScreen({super.key});

  @override
  State<PersonalisedCarePlanScreen> createState() =>
      _PersonalisedCarePlanScreenState();
}

class _PersonalisedCarePlanScreenState
    extends State<PersonalisedCarePlanScreen> {
  int _routineTab = 0; // 0 = Morning, 1 = Evening, 2 = Weekly

  static const _routines = [
    (
      icon: Icons.wb_sunny_outlined,
      title: 'Morning Scalp & Nutrition',
      subtitle: 'Gentle detangling + protein-rich breakfast',
      body:
          'Use a wide-tooth wooden comb on dry hair and aim for 500ml water within 30 minutes of waking.',
    ),
    (
      icon: Icons.bedtime_outlined,
      title: 'Evening Peptide Serum',
      subtitle: 'Apply 1ml to crown & massage 3 mins',
      body:
          'Gentle fingertip massage supports local circulation before your 7–8 hour sleep window.',
    ),
    (
      icon: Icons.calendar_today_outlined,
      title: 'Weekly Scalp Reset',
      subtitle: 'Mild shampoo 3x/week + Sunday oil massage',
      body:
          'Avoid hot water while rinsing; use lukewarm water to protect the scalp moisture barrier.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final routine = _routines[_routineTab];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: MobileFrame(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.gutterLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleBackButton(
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Text(
                      'Personalised Care Plan',
                      style: AppTypography.titleMd(),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                // Routine Tabs
                SegmentedPillBar(
                  labels: const ['Morning', 'Evening', 'Weekly'],
                  selectedIndex: _routineTab,
                  onChanged: (idx) => setState(() => _routineTab = idx),
                  expand: true,
                ),
                const SizedBox(height: AppSpacing.gutterSm),

                // Routine Detail Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterLg),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.primaryContainer,
                              borderRadius: BorderRadius.circular(AppRadii.md),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              routine.icon,
                              size: 20,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  routine.title,
                                  style: AppTypography.titleSm(),
                                ),
                                Text(
                                  routine.subtitle,
                                  style: AppTypography.bodySm(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(routine.body, style: AppTypography.bodySm()),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                // Lifestyle Recommendations
                Text('Lifestyle Guidance', style: AppTypography.titleMd()),
                const SizedBox(height: AppSpacing.gutterSm),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: AppSpacing.gutterXs,
                  crossAxisSpacing: AppSpacing.gutterXs,
                  childAspectRatio: 1.45,
                  children: const [
                    _LifestyleTile(
                      icon: Icons.restaurant_outlined,
                      title: 'Nutrition',
                      subtitle: 'Iron, zinc & biotin-rich whole foods',
                    ),
                    _LifestyleTile(
                      icon: Icons.water_drop_outlined,
                      title: 'Hydration',
                      subtitle: '2.5–3L daily water target',
                    ),
                    _LifestyleTile(
                      icon: Icons.bedtime_outlined,
                      title: 'Sleep',
                      subtitle: '7–8 hrs consistent rest',
                    ),
                    _LifestyleTile(
                      icon: Icons.self_improvement_outlined,
                      title: 'Stress Care',
                      subtitle: '10-min daily breathwork',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                // Suggested Care Products
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Suggested Care Products',
                      style: AppTypography.titleMd(),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) =>
                                const MainShellScreen(initialTab: 2),
                          ),
                          (route) => false,
                        );
                      },
                      child: Text(
                        'See All',
                        style: AppTypography.labelSm(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                InkWell(
                  onTap: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => const MainShellScreen(initialTab: 2),
                      ),
                      (route) => false,
                    );
                  },
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.gutterMd),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        const HairWiseImage(
                          imageUrl: AppImages.productSerum,
                          width: 60,
                          height: 60,
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppRadii.md),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterMd),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hair Serum',
                                style: AppTypography.labelSm(
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                'FolliCare Botanical Peptide Serum',
                                style: AppTypography.titleSm(),
                              ),
                              Text(
                                'Lightweight leave-in support for crown density',
                                style: AppTypography.bodySm(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                // Professional Guidance Callout
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Want a specialist to review your routine?',
                          style: AppTypography.bodySm(
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) =>
                                  const MainShellScreen(initialTab: 3),
                            ),
                            (route) => false,
                          );
                        },
                        borderRadius: BorderRadius.circular(AppRadii.full),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterMd,
                            vertical: AppSpacing.gutterXs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(AppRadii.full),
                          ),
                          child: Text(
                            'Consult',
                            style: AppTypography.labelSm(
                              color: AppColors.onPrimary,
                            ),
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
      ),
    );
  }
}

class _LifestyleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _LifestyleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(height: AppSpacing.gutter2xs),
          Text(title, style: AppTypography.titleSm()),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySm(),
          ),
        ],
      ),
    );
  }
}
