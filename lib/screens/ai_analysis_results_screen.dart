import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'main_shell_screen.dart';
import 'personalised_care_plan_screen.dart';

class AiAnalysisResultsScreen extends StatefulWidget {
  const AiAnalysisResultsScreen({super.key});

  @override
  State<AiAnalysisResultsScreen> createState() =>
      _AiAnalysisResultsScreenState();
}

class _AiAnalysisResultsScreenState extends State<AiAnalysisResultsScreen> {
  bool _showLoading = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) {
        setState(() => _showLoading = false);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleBackButton(
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    Text('Assessment Result', style: AppTypography.titleMd()),
                    TextButton(
                      onPressed: () =>
                          setState(() => _showLoading = !_showLoading),
                      child: Text(
                        _showLoading ? 'Show Result' : 'Loading View',
                        style: AppTypography.labelSm(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),

                Expanded(
                  child: SingleChildScrollView(
                    child: _showLoading
                        ? _buildLoadingView()
                        : _buildResultView(state),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterXl),
      child: Column(
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 4),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.document_scanner_outlined,
              size: 40,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Text(
            'Analysing Your Hair Health',
            textAlign: TextAlign.center,
            style: AppTypography.headlineMd(),
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          Text(
            'EfficientNet computer vision is reviewing visible scalp patterns.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.gutterMd),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: const Column(
              children: [
                _AnalysisStepRow(
                  icon: Icons.check_circle_outline,
                  color: AppColors.primary,
                  text: 'Reviewing uploaded image',
                ),
                SizedBox(height: AppSpacing.gutterSm),
                _AnalysisStepRow(
                  icon: Icons.check_circle_outline,
                  color: AppColors.primary,
                  text: 'Analysing visible scalp patterns',
                ),
                SizedBox(height: AppSpacing.gutterSm),
                _AnalysisStepRow(
                  icon: Icons.hourglass_top_rounded,
                  color: AppColors.onSurfaceVariant,
                  text: 'Preparing your personalised guidance...',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultView(HairWiseState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Result Summary Header Card
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Row(
            children: [
              HairWiseImage(
                imageUrl: AppImages.scalpSampleAfter,
                localFilePath: state.capturedLocalImagePath,
                width: 76,
                height: 76,
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppRadii.md),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '04 Dec 2026 • Sample Result',
                      style: AppTypography.monoSm(),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Mild Crown Thinning Pattern',
                      style: AppTypography.headlineSm(),
                    ),
                    const SizedBox(height: AppSpacing.gutter2xs),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterXs,
                        vertical: AppSpacing.gutter2xs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer,
                        borderRadius: BorderRadius.circular(AppRadii.full),
                      ),
                      child: Text(
                        '84% Confidence',
                        style: AppTypography.monoSm(
                          color: AppColors.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterMd),

        // AI Assessment Summary Card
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
              Text('AI Assessment Summary', style: AppTypography.titleMd()),
              const SizedBox(height: AppSpacing.gutterSm),
              Text(
                'Visible scalp spacing around the crown is slightly wider than surrounding density, with minimal signs of surface flaking.',
                style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: AppSpacing.gutterXs),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.outlineVariant),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Key Observations', style: AppTypography.labelMd()),
                    const SizedBox(height: AppSpacing.gutter2xs),
                    Text(
                      '• Early-stage thinning pattern at crown',
                      style: AppTypography.bodySm(),
                    ),
                    Text(
                      '• Scalp surface appears calm without visible redness',
                      style: AppTypography.bodySm(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterMd),

        // Disclaimer Banner
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          decoration: BoxDecoration(
            color: AppColors.warningContainer,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.info_outline,
                size: 20,
                color: AppColors.onWarningContainer,
              ),
              const SizedBox(width: AppSpacing.gutterXs),
              Expanded(
                child: Text(
                  'This AI-assisted assessment is for informational purposes only and is not a medical diagnosis.',
                  style: AppTypography.bodySm(
                    color: AppColors.onWarningContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterMd),

        // Actions
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const PersonalisedCarePlanScreen(),
              ),
            );
          },
          child: const Text('View Personalised Guidance'),
        ),
        const SizedBox(height: AppSpacing.gutterXs),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  state.saveNewAssessment();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Assessment saved to your history!'),
                    ),
                  );
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => const MainShellScreen(initialTab: 0),
                    ),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 44),
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.onPrimaryContainer,
                ),
                child: const Text('Save Assessment'),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterXs),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => const MainShellScreen(initialTab: 1),
                    ),
                    (route) => false,
                  );
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 44),
                ),
                child: const Text('Track Progress'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AnalysisStepRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const _AnalysisStepRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: AppSpacing.gutterXs),
        Expanded(
          child: Text(
            text,
            style: AppTypography.labelMd(color: color),
          ),
        ),
      ],
    );
  }
}
