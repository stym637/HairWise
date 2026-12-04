import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'welcome_screen.dart';

class _OnboardingSlide {
  final String eyebrow;
  final IconData eyebrowIcon;
  final String title;
  final String description;

  const _OnboardingSlide({
    required this.eyebrow,
    required this.eyebrowIcon,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentSlide = 0;

  static const List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      eyebrow: 'Step 1 of 3 • AI Scalp Insights',
      eyebrowIcon: Icons.center_focus_strong,
      title: 'Understand Your Hair Better',
      description:
          'Get insights into your hair and scalp condition with AI-powered image analysis.',
    ),
    _OnboardingSlide(
      eyebrow: 'Step 2 of 3 • Tailored Routine',
      eyebrowIcon: Icons.checklist_rounded,
      title: 'Care Designed for You',
      description:
          'Receive hair-care guidance based on your hair concerns and lifestyle.',
    ),
    _OnboardingSlide(
      eyebrow: 'Step 3 of 3 • Track Changes',
      eyebrowIcon: Icons.trending_up_rounded,
      title: 'Your Hair Journey, Tracked',
      description:
          'Monitor changes in your hair health through regular assessments.',
    ),
  ];

  void _goToWelcome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
    );
  }

  void _nextSlide() {
    if (_currentSlide < _slides.length - 1) {
      setState(() => _currentSlide++);
    } else {
      _goToWelcome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentSlide];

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
                    Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer,
                            borderRadius: BorderRadius.circular(AppRadii.sm),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.spa,
                            size: 18,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterXs),
                        Text(
                          'HairWise',
                          style: AppTypography.headlineSm(),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        if (_currentSlide < 2) {
                          setState(() => _currentSlide = 2);
                        } else {
                          _goToWelcome();
                        }
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.onSurfaceVariant,
                        minimumSize: const Size(64, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                      ),
                      child: Text(
                        'Skip',
                        style: AppTypography.labelLg(
                          color: AppColors.onSurfaceVariant,
                        ),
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.gutterMd),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(AppRadii.xl),
                            border: Border.all(color: AppColors.outlineVariant),
                          ),
                          child: const HairWiseImage(
                            imageUrl: AppImages.onboardingScan,
                            height: 240,
                            width: double.infinity,
                            borderRadius: BorderRadius.all(
                              Radius.circular(AppRadii.lg),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterXl),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: Column(
                            key: ValueKey(_currentSlide),
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.gutterSm,
                                  vertical: AppSpacing.gutter2xs,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryContainer,
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.full),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      slide.eyebrowIcon,
                                      size: 16,
                                      color: AppColors.onPrimaryContainer,
                                    ),
                                    const SizedBox(width: AppSpacing.gutter2xs),
                                    Text(
                                      slide.eyebrow,
                                      style: AppTypography.labelSm(
                                        color: AppColors.onPrimaryContainer,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterSm),
                              Text(
                                slide.title,
                                textAlign: TextAlign.center,
                                style: AppTypography.headlineLgMobile(),
                              ),
                              const SizedBox(height: AppSpacing.gutterSm),
                              Text(
                                slide.description,
                                textAlign: TextAlign.center,
                                style: AppTypography.bodyLg(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterXl),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_slides.length, (i) {
                            final active = i == _currentSlide;
                            return GestureDetector(
                              onTap: () => setState(() => _currentSlide = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.gutter2xs,
                                ),
                                width: active ? 24 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.primary
                                      : AppColors.outline,
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.full),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),

                // Footer CTA
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: ElevatedButton(
                    onPressed: _nextSlide,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_currentSlide == 2 ? 'Get Started' : 'Next'),
                        const SizedBox(width: AppSpacing.gutterXs),
                        const Icon(Icons.arrow_forward, size: 20),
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
}
