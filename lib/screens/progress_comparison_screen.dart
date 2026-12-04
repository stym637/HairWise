import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'assessment_capture_screen.dart';

class ProgressComparisonScreen extends StatefulWidget {
  const ProgressComparisonScreen({super.key});

  @override
  State<ProgressComparisonScreen> createState() =>
      _ProgressComparisonScreenState();
}

class _ProgressComparisonScreenState extends State<ProgressComparisonScreen> {
  double _sliderValue = 0.5;
  late final TextEditingController _notesController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final state = HairWiseScope.of(context);
      _notesController = TextEditingController(text: state.personalNotes);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);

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
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Progress',
                      style: AppTypography.headlineLgMobile(),
                    ),
                    Text(
                      'Track scalp changes across assessments',
                      style: AppTypography.bodySm(),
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
                  child: Text(
                    '${state.assessments.length} Checks',
                    style: AppTypography.monoSm(
                      color: AppColors.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Before / After Comparison Slider Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterMd),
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
                      Text('Scalp Comparison', style: AppTypography.titleMd()),
                      Text(
                        'Sep vs Dec (Sample)',
                        style: AppTypography.monoSm(),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final totalW = constraints.maxWidth;
                      final splitX = totalW * _sliderValue;
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        child: Container(
                          height: 210,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineVariant),
                            borderRadius: BorderRadius.circular(AppRadii.md),
                          ),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: HairWiseImage(
                                  imageUrl: AppImages.scalpSampleAfter,
                                  width: totalW,
                                  height: 210,
                                ),
                              ),
                              Positioned.fill(
                                child: ClipRect(
                                  clipper: _WidthClipper(_sliderValue),
                                  child: HairWiseImage(
                                    imageUrl: AppImages.scalpSampleBefore,
                                    width: totalW,
                                    height: 210,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: splitX - 1,
                                top: 0,
                                bottom: 0,
                                child: Container(
                                  width: 2,
                                  color: AppColors.surface,
                                ),
                              ),
                              Positioned(
                                left: AppSpacing.gutterXs,
                                bottom: AppSpacing.gutterXs,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.gutterXs,
                                    vertical: AppSpacing.gutter2xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.onSurface,
                                    borderRadius:
                                        BorderRadius.circular(AppRadii.sm),
                                  ),
                                  child: Text(
                                    'Before',
                                    style: AppTypography.labelSm(
                                      color: AppColors.surface,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: AppSpacing.gutterXs,
                                bottom: AppSpacing.gutterXs,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.gutterXs,
                                    vertical: AppSpacing.gutter2xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius:
                                        BorderRadius.circular(AppRadii.sm),
                                  ),
                                  child: Text(
                                    'Latest',
                                    style: AppTypography.labelSm(
                                      color: AppColors.onPrimary,
                                    ),
                                  ),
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
                    min: 0.1,
                    max: 0.9,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _sliderValue = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Next Reminder Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterMd),
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadii.lg),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.event_available_outlined,
                    size: 22,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Next Check-In Due',
                          style: AppTypography.titleSm(
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                        Text(
                          '18 Dec 2026 (In 14 days)',
                          style: AppTypography.monoSm(),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AssessmentCaptureScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(AppRadii.full),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterSm,
                        vertical: AppSpacing.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadii.full),
                      ),
                      child: Text(
                        'Scan Now',
                        style: AppTypography.labelSm(
                          color: AppColors.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Assessment Timeline
            Text('Assessment History', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterSm),
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterMd),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                children: List.generate(state.assessments.length, (i) {
                  final record = state.assessments[i];
                  final dotColor = i == 0
                      ? AppColors.primary
                      : (i == 1 ? AppColors.secondary : AppColors.outline);
                  return Container(
                    padding: EdgeInsets.only(
                      top: i == 0 ? 0 : AppSpacing.gutterSm,
                      bottom: i == state.assessments.length - 1
                          ? 0
                          : AppSpacing.gutterMd,
                    ),
                    decoration: i > 0
                        ? const BoxDecoration(
                            border: Border(
                              top: BorderSide(color: AppColors.outlineVariant),
                            ),
                          )
                        : null,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          margin: const EdgeInsets.only(top: 6),
                          decoration: BoxDecoration(
                            color: dotColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    record.title,
                                    style: AppTypography.titleSm(),
                                  ),
                                  Text(
                                    record.dateLabel,
                                    style: AppTypography.monoSm(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                record.summary,
                                style: AppTypography.bodySm(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Personal Notes
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterMd),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Personal Notes', style: AppTypography.titleSm()),
                  const SizedBox(height: AppSpacing.gutterXs),
                  TextField(
                    controller: _notesController,
                    maxLines: 2,
                    style: AppTypography.bodySm(color: AppColors.onSurface),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.surfaceContainerLow,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        borderSide:
                            const BorderSide(color: AppColors.outlineVariant),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        borderSide:
                            const BorderSide(color: AppColors.outlineVariant),
                      ),
                    ),
                    onChanged: state.updatePersonalNotes,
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

class _WidthClipper extends CustomClipper<Rect> {
  final double factor;
  _WidthClipper(this.factor);

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * factor, size.height);

  @override
  bool shouldReclip(_WidthClipper oldClipper) => oldClipper.factor != factor;
}
