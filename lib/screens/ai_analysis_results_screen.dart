import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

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
    _timer = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _showLoading = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _saveAndReturnHome() async {
    final state = HairWiseScope.of(context);
    await state.createNewAssessment();
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      HairWiseRoutes.mainShell,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return HairWiseScreenFrame(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HairWiseSpacing.pageMargin,
          vertical: HairWiseSpacing.gutterLg,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HairWiseCircleBackButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
                Text('Assessment Result', style: HairWiseTypography.titleMd),
                TextButton(
                  onPressed: () => setState(() => _showLoading = !_showLoading),
                  child: Text(
                    _showLoading ? 'Show Result' : 'Loading View',
                    style: HairWiseTypography.labelSm.copyWith(
                      color: HairWiseColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: _showLoading ? _buildLoadingView() : _buildResultView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: HairWiseColors.primaryContainer,
              shape: BoxShape.circle,
              border: Border.all(color: HairWiseColors.primary, width: 4),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.document_scanner,
              size: 40,
              color: HairWiseColors.primary,
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),
          Text(
            'Analysing Your Hair Health',
            style: HairWiseTypography.headlineMd,
          ),
          const SizedBox(height: HairWiseSpacing.gutterXs),
          Text(
            'EfficientNet computer vision is reviewing visible scalp patterns.',
            style: HairWiseTypography.bodyMd,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              child: Column(
                children: const [
                  _ScanStepRow(
                    icon: Icons.check_circle,
                    text: 'Reviewing uploaded image',
                    done: true,
                  ),
                  SizedBox(height: HairWiseSpacing.gutterSm),
                  _ScanStepRow(
                    icon: Icons.check_circle,
                    text: 'Analysing visible scalp patterns',
                    done: true,
                  ),
                  SizedBox(height: HairWiseSpacing.gutterSm),
                  _ScanStepRow(
                    icon: Icons.hourglass_top,
                    text: 'Preparing your personalised guidance...',
                    done: false,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultView() {
    final capturedBytes = HairWiseScope.of(context).selectedCapturedImageBytes;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: HairWiseSpacing.gutterMd),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              child: Row(
                children: [
                  capturedBytes != null && capturedBytes.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(HairWiseRadii.md),
                          child: Image.memory(
                            capturedBytes,
                            width: 76,
                            height: 76,
                            fit: BoxFit.cover,
                          ),
                        )
                      : const HairWiseNetworkImage(
                          url: HairWiseAssets.scalpSampleAfter,
                          width: 76,
                          height: 76,
                          borderRadius: HairWiseRadii.md,
                        ),
                  const SizedBox(width: HairWiseSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '04 Dec 2026 • Sample Result',
                          style: HairWiseTypography.monoSm,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Mild Crown Thinning Pattern',
                          style: HairWiseTypography.headlineSm,
                        ),
                        const SizedBox(height: 6),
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
                            '84% Confidence',
                            style: HairWiseTypography.monoSm.copyWith(
                              color: HairWiseColors.onPrimaryContainer,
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
          const SizedBox(height: HairWiseSpacing.gutterMd),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('AI Assessment Summary',
                      style: HairWiseTypography.titleMd),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Text(
                    'Visible scalp spacing around the crown is slightly wider than surrounding density, with minimal signs of surface flaking.',
                    style: HairWiseTypography.bodyMd,
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  const Divider(color: HairWiseColors.outlineVariant),
                  const SizedBox(height: HairWiseSpacing.gutterXs),
                  Text('Key Observations', style: HairWiseTypography.labelMd),
                  const SizedBox(height: 4),
                  Text(
                    '• Early-stage thinning pattern at crown',
                    style: HairWiseTypography.bodySm,
                  ),
                  Text(
                    '• Scalp surface appears calm without visible redness',
                    style: HairWiseTypography.bodySm,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterMd),
          Container(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            decoration: BoxDecoration(
              color: HairWiseColors.warningContainer,
              borderRadius: BorderRadius.circular(HairWiseRadii.md),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 20,
                  color: HairWiseColors.onWarningContainer,
                ),
                const SizedBox(width: HairWiseSpacing.gutterXs),
                Expanded(
                  child: Text(
                    'This AI-assisted assessment is for informational purposes only and is not a medical diagnosis.',
                    style: HairWiseTypography.bodySm.copyWith(
                      color: HairWiseColors.onWarningContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterMd),
          ElevatedButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(HairWiseRoutes.carePlan),
            child: const Text('View Personalised Guidance'),
          ),
          const SizedBox(height: HairWiseSpacing.gutterXs),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _saveAndReturnHome,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: HairWiseColors.primaryContainer,
                      foregroundColor: HairWiseColors.onPrimaryContainer,
                      elevation: 0,
                    ),
                    child: const Text('Save Assessment'),
                  ),
                ),
              ),
              const SizedBox(width: HairWiseSpacing.gutterXs),
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context)
                        .pushNamedAndRemoveUntil(
                      HairWiseRoutes.mainShell,
                      (route) => false,
                      arguments: 1,
                    ),
                    child: const Text('Track Progress'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScanStepRow extends StatelessWidget {
  const _ScanStepRow({
    required this.icon,
    required this.text,
    required this.done,
  });

  final IconData icon;
  final String text;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: done ? HairWiseColors.primary : HairWiseColors.onSurfaceVariant,
        ),
        const SizedBox(width: HairWiseSpacing.gutterXs),
        Expanded(
          child: Text(
            text,
            style: HairWiseTypography.labelMd.copyWith(
              color: done
                  ? HairWiseColors.primary
                  : HairWiseColors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
