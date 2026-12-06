import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class ProgressComparisonScreen extends StatefulWidget {
  const ProgressComparisonScreen({super.key});

  @override
  State<ProgressComparisonScreen> createState() =>
      _ProgressComparisonScreenState();
}

class _ProgressComparisonScreenState extends State<ProgressComparisonScreen> {
  double _sliderValue = 50;
  late TextEditingController _notesCtrl;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _notesCtrl =
          TextEditingController(text: HairWiseScope.of(context).personalNotes);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Progress',
                      overflow: TextOverflow.ellipsis,
                      style: HairWiseTypography.headlineLgMobile,
                    ),
                    Text(
                      'Track scalp changes across assessments',
                      overflow: TextOverflow.ellipsis,
                      style: HairWiseTypography.bodySm,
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
                  borderRadius: BorderRadius.circular(HairWiseRadii.full),
                ),
                child: Text(
                  '${state.assessments.length} Checks',
                  style: HairWiseTypography.monoSm.copyWith(
                    color: HairWiseColors.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // BEFORE / AFTER COMPARISON SLIDER
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Scalp Comparison',
                          overflow: TextOverflow.ellipsis,
                          style: HairWiseTypography.titleMd,
                        ),
                      ),
                      const SizedBox(width: HairWiseSpacing.gutterXs),
                      Text('Sep vs Dec (Sample)',
                          style: HairWiseTypography.monoSm),
                    ],
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;
                      final splitX = w * (_sliderValue / 100.0);
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(HairWiseRadii.md),
                        child: Container(
                          height: 210,
                          width: w,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: HairWiseColors.outlineVariant),
                          ),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: HairWiseNetworkImage(
                                  url: HairWiseAssets.scalpSampleAfter,
                                  width: w,
                                  height: 210,
                                  borderRadius: 0,
                                ),
                              ),
                              Positioned.fill(
                                child: ClipRect(
                                  clipper: _WidthClipper(splitX),
                                  child: HairWiseNetworkImage(
                                    url: HairWiseAssets.scalpSampleBefore,
                                    width: w,
                                    height: 210,
                                    borderRadius: 0,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: splitX - 1,
                                top: 0,
                                bottom: 0,
                                child: Container(
                                  width: 2,
                                  color: HairWiseColors.surface,
                                ),
                              ),
                              Positioned(
                                bottom: HairWiseSpacing.gutterXs,
                                left: HairWiseSpacing.gutterXs,
                                child: _tagBadge(
                                  'Before',
                                  HairWiseColors.onSurface,
                                  HairWiseColors.surface,
                                ),
                              ),
                              Positioned(
                                bottom: HairWiseSpacing.gutterXs,
                                right: HairWiseSpacing.gutterXs,
                                child: _tagBadge(
                                  'Latest',
                                  HairWiseColors.primary,
                                  HairWiseColors.onPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  Slider(
                    value: _sliderValue,
                    min: 10,
                    max: 90,
                    activeColor: HairWiseColors.primary,
                    onChanged: (v) => setState(() => _sliderValue = v),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // NEXT REMINDER
          Container(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            decoration: BoxDecoration(
              color: HairWiseColors.primaryContainer,
              borderRadius: BorderRadius.circular(HairWiseRadii.lg),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.event_note,
                  size: 22,
                  color: HairWiseColors.primary,
                ),
                const SizedBox(width: HairWiseSpacing.gutterSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Next Check-In Due',
                        style: HairWiseTypography.titleSm.copyWith(
                          color: HairWiseColors.onPrimaryContainer,
                        ),
                      ),
                      Text(
                        '18 Dec 2026 (In 14 days)',
                        style: HairWiseTypography.monoSm,
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context)
                      .pushNamed(HairWiseRoutes.assessmentCapture),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(
                      horizontal: HairWiseSpacing.gutterSm,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(HairWiseRadii.full),
                    ),
                  ),
                  child: const Text('Scan Now'),
                ),
              ],
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // ASSESSMENT TIMELINE
          Text('Assessment History', style: HairWiseTypography.titleMd),
          const SizedBox(height: HairWiseSpacing.gutterSm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              child: Column(
                children: List.generate(state.assessments.length, (i) {
                  final item = state.assessments[i];
                  final dotColor = i == 0
                      ? HairWiseColors.primary
                      : i == 1
                          ? HairWiseColors.secondary
                          : HairWiseColors.outline;
                  return Container(
                    padding: EdgeInsets.only(
                      top: i == 0 ? 0 : HairWiseSpacing.gutterSm,
                      bottom: i == state.assessments.length - 1
                          ? 0
                          : HairWiseSpacing.gutterSm,
                    ),
                    decoration: i == state.assessments.length - 1
                        ? null
                        : const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: HairWiseColors.outlineVariant,
                              ),
                            ),
                          ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          margin: const EdgeInsets.only(top: 5),
                          decoration: BoxDecoration(
                            color: dotColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: HairWiseSpacing.gutterSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      overflow: TextOverflow.ellipsis,
                                      style: HairWiseTypography.titleSm,
                                    ),
                                  ),
                                  const SizedBox(width: HairWiseSpacing.gutterXs),
                                  Text(item.dateLabel,
                                      style: HairWiseTypography.monoSm),
                                ],
                              ),
                              Text(item.subtitle,
                                  style: HairWiseTypography.bodySm),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // PERSONAL NOTES
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Personal Notes', style: HairWiseTypography.titleSm),
                  const SizedBox(height: HairWiseSpacing.gutterXs),
                  TextField(
                    controller: _notesCtrl,
                    maxLines: 2,
                    style: HairWiseTypography.bodySm.copyWith(
                      color: HairWiseColors.onSurface,
                    ),
                    decoration: const InputDecoration(
                      fillColor: HairWiseColors.surfaceContainerLow,
                    ),
                    onChanged: (v) => state.updateNotes(v),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tagBadge(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HairWiseSpacing.gutterXs,
        vertical: HairWiseSpacing.gutter2xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(HairWiseRadii.sm),
      ),
      child: Text(
        label,
        style: HairWiseTypography.labelSm.copyWith(color: fg),
      ),
    );
  }
}

class _WidthClipper extends CustomClipper<Rect> {
  _WidthClipper(this.width);
  final double width;

  @override
  Rect getClip(Size size) => Rect.fromLTWH(0, 0, width, size.height);

  @override
  bool shouldReclip(_WidthClipper oldClipper) => oldClipper.width != width;
}
