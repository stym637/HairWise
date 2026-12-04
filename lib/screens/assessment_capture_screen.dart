import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import '../constants/app_images.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'ai_analysis_results_screen.dart';

class AssessmentCaptureScreen extends StatefulWidget {
  const AssessmentCaptureScreen({super.key});

  @override
  State<AssessmentCaptureScreen> createState() =>
      _AssessmentCaptureScreenState();
}

class _AssessmentCaptureScreenState extends State<AssessmentCaptureScreen> {
  bool _isPreview = false;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final state = HairWiseScope.of(context);
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1200,
        imageQuality: 85,
      );
      if (file != null) {
        state.setCapturedLocalImage(file.path);
      }
    } catch (_) {
      // Fallback gracefully to sample scalp preview when camera/gallery is unavailable (e.g. desktop/emulator).
    }
    if (mounted) {
      setState(() => _isPreview = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: MobileFrame(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
              vertical: AppSpacing.gutterLg,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleBackButton(
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Text('Hair Assessment', style: AppTypography.titleMd()),
                    TextButton(
                      onPressed: () => setState(() => _isPreview = !_isPreview),
                      child: Text(
                        _isPreview ? 'Guidelines' : 'Preview',
                        style: AppTypography.labelSm(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),

                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.gutterMd,
                    ),
                    child: _isPreview
                        ? _buildPreviewView(state)
                        : _buildCaptureView(),
                  ),
                ),

                // Footer CTA
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AiAnalysisResultsScreen(),
                        ),
                      );
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome, size: 20),
                        SizedBox(width: AppSpacing.gutterXs),
                        Text('Confirm & Analyse'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCaptureView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Start Your Hair Assessment',
          style: AppTypography.headlineLgMobile(),
        ),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Take or upload a clear overhead scalp photo for AI-assisted pattern analysis.',
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterMd),

        // Dashed Capture Area
        CustomPaint(
          painter: _DashedBorderPainter(
            color: AppColors.outline,
            radius: AppRadii.xl,
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.gutterXl),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadii.xl),
            ),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.add_a_photo_outlined,
                    size: 28,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                Text(
                  'Upload or Capture Scalp Image',
                  style: AppTypography.titleSm(),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _pickImage(ImageSource.camera),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 44),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.photo_camera_outlined, size: 18),
                            SizedBox(width: AppSpacing.gutter2xs),
                            Text('Camera'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterXs),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 44),
                          backgroundColor: AppColors.primaryContainer,
                          foregroundColor: AppColors.onPrimaryContainer,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.photo_library_outlined, size: 18),
                            SizedBox(width: AppSpacing.gutter2xs),
                            Text('Gallery'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterMd),

        // Guidelines Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Image Quality Guidelines', style: AppTypography.titleSm()),
              const SizedBox(height: AppSpacing.gutterXs),
              const _GuidelineRow(
                icon: Icons.wb_sunny_outlined,
                text: 'Use bright, even natural lighting',
              ),
              const SizedBox(height: AppSpacing.gutter2xs),
              const _GuidelineRow(
                icon: Icons.center_focus_strong,
                text: 'Keep the scalp clearly visible and focused',
              ),
              const SizedBox(height: AppSpacing.gutter2xs),
              const _GuidelineRow(
                icon: Icons.straighten,
                text: 'Use a consistent overhead angle for tracking',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewView(HairWiseState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Preview Scalp Image', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Confirm the scalp area is clear and well-lit before AI analysis.',
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterSm),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.xl),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: HairWiseImage(
            imageUrl: AppImages.scalpSampleAfter,
            localFilePath: state.capturedLocalImagePath,
            width: double.infinity,
            height: 300,
            borderRadius: const BorderRadius.all(Radius.circular(AppRadii.lg)),
          ),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => _pickImage(ImageSource.camera),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Retake'),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterXs),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _pickImage(ImageSource.gallery),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Change Image'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GuidelineRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _GuidelineRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: AppSpacing.gutterXs),
        Expanded(child: Text(text, style: AppTypography.bodySm())),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  _DashedBorderPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      const dashWidth = 8.0;
      const dashSpace = 5.0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
