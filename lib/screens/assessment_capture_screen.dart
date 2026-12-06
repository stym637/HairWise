import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class AssessmentCaptureScreen extends StatefulWidget {
  const AssessmentCaptureScreen({super.key});

  @override
  State<AssessmentCaptureScreen> createState() => _AssessmentCaptureScreenState();
}

class _AssessmentCaptureScreenState extends State<AssessmentCaptureScreen> {
  bool _isPreview = false;
  final _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final state = HairWiseScope.of(context);
    try {
      final file = await _picker.pickImage(source: source, imageQuality: 85);
      if (file != null) {
        final bytes = await file.readAsBytes();
        state.setCapturedImage(file.path, bytes: bytes, name: file.name);
      }
    } catch (_) {
      // Fallback to sample preview if running on an emulator without camera/gallery.
      state.setCapturedImage(null);
    }
    if (!mounted) return;
    setState(() => _isPreview = true);
  }

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);
    final capturedBytes = state.selectedCapturedImageBytes;

    return HairWiseScreenFrame(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HairWiseSpacing.pageMargin,
          vertical: HairWiseSpacing.gutterLg,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HairWiseCircleBackButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                Text('Hair Assessment', style: HairWiseTypography.titleMd),
                TextButton(
                  onPressed: () => setState(() => _isPreview = !_isPreview),
                  child: Text(
                    _isPreview ? 'Guidelines' : 'Preview',
                    style: HairWiseTypography.labelSm.copyWith(
                      color: HairWiseColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: HairWiseSpacing.gutterMd,
                ),
                child: _isPreview
                    ? _buildPreviewView(capturedBytes)
                    : _buildCaptureView(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterMd),
              child: ElevatedButton.icon(
                onPressed: () => Navigator.of(context)
                    .pushNamed(HairWiseRoutes.aiAnalysisResults),
                icon: const Icon(Icons.auto_awesome, size: 20),
                label: const Text('Confirm & Analyse'),
              ),
            ),
          ],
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
          style: HairWiseTypography.headlineLgMobile,
        ),
        const SizedBox(height: 4),
        Text(
          'Take or upload a clear overhead scalp photo for AI-assisted pattern analysis.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(HairWiseSpacing.gutterXl),
          decoration: BoxDecoration(
            color: HairWiseColors.surface,
            borderRadius: BorderRadius.circular(HairWiseRadii.xl),
            border: Border.all(color: HairWiseColors.outline, width: 1.5),
          ),
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: HairWiseColors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.add_a_photo,
                  size: 28,
                  color: HairWiseColors.primary,
                ),
              ),
              const SizedBox(height: HairWiseSpacing.gutterSm),
              Text(
                'Upload or Capture Scalp Image',
                style: HairWiseTypography.titleSm,
              ),
              const SizedBox(height: HairWiseSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.camera),
                        icon: const Icon(Icons.photo_camera, size: 18),
                        label: const Text('Camera'),
                      ),
                    ),
                  ),
                  const SizedBox(width: HairWiseSpacing.gutterXs),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: HairWiseColors.primaryContainer,
                          foregroundColor: HairWiseColors.onPrimaryContainer,
                          elevation: 0,
                        ),
                        icon: const Icon(Icons.photo_library, size: 18),
                        label: const Text('Gallery'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Image Quality Guidelines',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: HairWiseSpacing.gutterXs),
                _GuidelineItem(
                  icon: Icons.wb_sunny,
                  text: 'Use bright, even natural lighting',
                ),
                SizedBox(height: 6),
                _GuidelineItem(
                  icon: Icons.center_focus_strong,
                  text: 'Keep the scalp clearly visible and focused',
                ),
                SizedBox(height: 6),
                _GuidelineItem(
                  icon: Icons.straighten,
                  text: 'Use a consistent overhead angle for tracking',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewView(Uint8List? capturedBytes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preview Scalp Image',
          style: HairWiseTypography.headlineLgMobile,
        ),
        const SizedBox(height: 4),
        Text(
          'Confirm the scalp area is clear and well-lit before AI analysis.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterSm),
            child: capturedBytes != null && capturedBytes.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(HairWiseRadii.lg),
                    child: Image.memory(
                      capturedBytes,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : const HairWiseNetworkImage(
                    url: HairWiseAssets.scalpSampleAfter,
                    height: 300,
                    width: double.infinity,
                    borderRadius: HairWiseRadii.lg,
                  ),
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _isPreview = false),
                child: const Text('Retake'),
              ),
            ),
            const SizedBox(width: HairWiseSpacing.gutterXs),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _pickImage(ImageSource.gallery),
                child: const Text('Change Image'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GuidelineItem extends StatelessWidget {
  const _GuidelineItem({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: HairWiseColors.primary),
        const SizedBox(width: HairWiseSpacing.gutterXs),
        Expanded(child: Text(text, style: HairWiseTypography.bodySm)),
      ],
    );
  }
}
