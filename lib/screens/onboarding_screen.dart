import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentSlide = 0;

  static const _slides = [
    (
      eyebrow: 'Step 1 of 3 • AI Scalp Insights',
      title: 'Understand Your Hair Better',
      desc: 'Get insights into your hair and scalp condition with AI-powered image analysis.',
      icon: Icons.center_focus_strong,
    ),
    (
      eyebrow: 'Step 2 of 3 • Tailored Routine',
      title: 'Care Designed for You',
      desc: 'Receive hair-care guidance based on your hair concerns and lifestyle.',
      icon: Icons.checklist,
    ),
    (
      eyebrow: 'Step 3 of 3 • Track Changes',
      title: 'Your Hair Journey, Tracked',
      desc: 'Monitor changes in your hair health through regular assessments.',
      icon: Icons.insights,
    ),
  ];

  void _nextSlide() {
    if (_currentSlide < _slides.length - 1) {
      setState(() => _currentSlide += 1);
    } else {
      Navigator.of(context).pushReplacementNamed(HairWiseRoutes.welcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentSlide];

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
                Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: HairWiseColors.primaryContainer,
                        borderRadius: BorderRadius.circular(HairWiseRadii.sm),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.spa,
                        size: 18,
                        color: HairWiseColors.primary,
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterXs),
                    Text('HairWise', style: HairWiseTypography.headlineSm),
                  ],
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).pushReplacementNamed(HairWiseRoutes.welcome),
                  child: Text(
                    'Skip',
                    style: HairWiseTypography.labelLg.copyWith(
                      color: HairWiseColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
                        decoration: BoxDecoration(
                          color: HairWiseColors.surface,
                          borderRadius: BorderRadius.circular(HairWiseRadii.xl),
                          border: Border.all(color: HairWiseColors.outlineVariant),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x0A000000),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const HairWiseNetworkImage(
                          url: HairWiseAssets.onboardingScan,
                          height: 240,
                          width: double.infinity,
                          borderRadius: HairWiseRadii.lg,
                        ),
                      ),
                      const SizedBox(height: HairWiseSpacing.gutterXl),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: HairWiseSpacing.gutterSm,
                          vertical: HairWiseSpacing.gutter2xs,
                        ),
                        decoration: BoxDecoration(
                          color: HairWiseColors.primaryContainer,
                          borderRadius: BorderRadius.circular(HairWiseRadii.full),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              slide.icon,
                              size: 16,
                              color: HairWiseColors.onPrimaryContainer,
                            ),
                            const SizedBox(width: HairWiseSpacing.gutter2xs),
                            Flexible(
                              child: Text(
                                slide.eyebrow,
                                overflow: TextOverflow.ellipsis,
                                style: HairWiseTypography.labelSm.copyWith(
                                  color: HairWiseColors.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: HairWiseSpacing.gutterSm),
                      Text(
                        slide.title,
                        style: HairWiseTypography.headlineLgMobile,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: HairWiseSpacing.gutterXs),
                      Text(
                        slide.desc,
                        style: HairWiseTypography.bodyLg.copyWith(
                          color: HairWiseColors.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: HairWiseSpacing.gutterXl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_slides.length, (i) {
                          final active = i == _currentSlide;
                          return GestureDetector(
                            onTap: () => setState(() => _currentSlide = i),
                            child: AnimatedContainer(
                              duration: HairWiseDurations.stateChange,
                              width: active ? 24 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: active
                                    ? HairWiseColors.primary
                                    : HairWiseColors.outline,
                                borderRadius:
                                    BorderRadius.circular(HairWiseRadii.full),
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterMd),
              child: ElevatedButton(
                onPressed: _nextSlide,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_currentSlide == 2 ? 'Get Started' : 'Next'),
                    const SizedBox(width: HairWiseSpacing.gutterXs),
                    const Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
