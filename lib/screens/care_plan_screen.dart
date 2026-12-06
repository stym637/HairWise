import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class CarePlanScreen extends StatefulWidget {
  const CarePlanScreen({super.key});

  @override
  State<CarePlanScreen> createState() => _CarePlanScreenState();
}

class _CarePlanScreenState extends State<CarePlanScreen> {
  int _tab = 0; // 0 = Morning, 1 = Evening, 2 = Weekly

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);
    final keys = ['morning', 'evening', 'weekly'];
    final icons = [Icons.wb_sunny_outlined, Icons.bedtime_outlined, Icons.calendar_today];
    final routine = state.careRoutines[keys[_tab]]!;

    return HairWiseScreenFrame(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: HairWiseSpacing.pageMargin,
          vertical: HairWiseSpacing.gutterLg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HairWiseCircleBackButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                Text('Personalised Care Plan', style: HairWiseTypography.titleMd),
                const SizedBox(width: 40),
              ],
            ),
            const SizedBox(height: HairWiseSpacing.gutterLg),

            // ROUTINE TABS
            Container(
              padding: const EdgeInsets.all(HairWiseSpacing.gutter2xs),
              decoration: BoxDecoration(
                color: HairWiseColors.surfaceContainer,
                borderRadius: BorderRadius.circular(HairWiseRadii.full),
              ),
              child: Row(
                children: ['Morning', 'Evening', 'Weekly'].asMap().entries.map((entry) {
                  final active = entry.key == _tab;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tab = entry.key),
                      child: AnimatedContainer(
                        duration: HairWiseDurations.stateChange,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: active ? HairWiseColors.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(HairWiseRadii.full),
                        ),
                        child: Text(
                          entry.value,
                          style: HairWiseTypography.labelSm.copyWith(
                            color: active
                                ? HairWiseColors.onPrimary
                                : HairWiseColors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: HairWiseSpacing.gutterSm),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: HairWiseColors.primaryContainer,
                            borderRadius: BorderRadius.circular(HairWiseRadii.md),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            icons[_tab],
                            size: 20,
                            color: HairWiseColors.primary,
                          ),
                        ),
                        const SizedBox(width: HairWiseSpacing.gutterSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(routine.title, style: HairWiseTypography.titleSm),
                              Text(routine.subtitle, style: HairWiseTypography.bodySm),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: HairWiseSpacing.gutterSm),
                    Text(routine.detail, style: HairWiseTypography.bodySm),
                  ],
                ),
              ),
            ),
            const SizedBox(height: HairWiseSpacing.gutterLg),

            // LIFESTYLE RECOMMENDATIONS
            Text('Lifestyle Guidance', style: HairWiseTypography.titleMd),
            const SizedBox(height: HairWiseSpacing.gutterSm),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: HairWiseSpacing.gutterXs,
              crossAxisSpacing: HairWiseSpacing.gutterXs,
              childAspectRatio: 1.55,
              children: const [
                _LifestyleTile(
                  icon: Icons.restaurant,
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
                  icon: Icons.self_improvement,
                  title: 'Stress Care',
                  subtitle: '10-min daily breathwork',
                ),
              ],
            ),
            const SizedBox(height: HairWiseSpacing.gutterLg),

            // RECOMMENDED PRODUCTS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Suggested Care Products', style: HairWiseTypography.titleMd),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
                    HairWiseRoutes.mainShell,
                    (route) => false,
                    arguments: 2,
                  ),
                  child: Text(
                    'See All',
                    style: HairWiseTypography.labelSm.copyWith(
                      color: HairWiseColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HairWiseSpacing.gutterSm),
            InkWell(
              onTap: () => Navigator.of(context).pushNamedAndRemoveUntil(
                HairWiseRoutes.mainShell,
                (route) => false,
                arguments: 2,
              ),
              borderRadius: BorderRadius.circular(HairWiseRadii.lg),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
                  child: Row(
                    children: [
                      const HairWiseNetworkImage(
                        url: HairWiseAssets.productSerum,
                        width: 60,
                        height: 60,
                        borderRadius: HairWiseRadii.md,
                      ),
                      const SizedBox(width: HairWiseSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hair Serum',
                              style: HairWiseTypography.labelSm.copyWith(
                                color: HairWiseColors.primary,
                              ),
                            ),
                            Text(
                              'FolliCare Botanical Peptide Serum',
                              style: HairWiseTypography.titleSm,
                            ),
                            Text(
                              'Lightweight leave-in support for crown density',
                              style: HairWiseTypography.bodySm,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: HairWiseSpacing.gutterLg),

            // PROFESSIONAL GUIDANCE CALLOUT
            Container(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              decoration: BoxDecoration(
                color: HairWiseColors.primaryContainer,
                borderRadius: BorderRadius.circular(HairWiseRadii.lg),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Want a specialist to review your routine?',
                      style: HairWiseTypography.bodySm.copyWith(
                        color: HairWiseColors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: HairWiseSpacing.gutterSm),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                      HairWiseRoutes.mainShell,
                      (route) => false,
                      arguments: 3,
                    ),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(0, 38),
                      padding: const EdgeInsets.symmetric(
                        horizontal: HairWiseSpacing.gutterMd,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(HairWiseRadii.full),
                      ),
                    ),
                    child: const Text('Consult'),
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

class _LifestyleTile extends StatelessWidget {
  const _LifestyleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: HairWiseColors.primary),
            const SizedBox(height: 4),
            Text(title, style: HairWiseTypography.titleSm),
            Text(subtitle, style: HairWiseTypography.bodySm),
          ],
        ),
      ),
    );
  }
}
