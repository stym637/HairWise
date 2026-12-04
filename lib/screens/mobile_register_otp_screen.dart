import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'login_reset_screen.dart';
import 'profile_setup_screen.dart';

class MobileRegisterOtpScreen extends StatefulWidget {
  const MobileRegisterOtpScreen({super.key});

  @override
  State<MobileRegisterOtpScreen> createState() =>
      _MobileRegisterOtpScreenState();
}

class _MobileRegisterOtpScreenState extends State<MobileRegisterOtpScreen> {
  bool _isOtpStep = false;
  String _countryCode = '+977';
  late final TextEditingController _phoneController;
  final List<TextEditingController> _otpControllers = [
    TextEditingController(text: '4'),
    TextEditingController(text: '8'),
    TextEditingController(text: '2'),
    TextEditingController(text: '9'),
    TextEditingController(),
    TextEditingController(),
  ];
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());

  int _secondsRemaining = 42;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(text: '98765 43210');
  }

  void _startTimer() {
    _countdownTimer?.cancel();
    setState(() => _secondsRemaining = 42);
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  void _switchStep(bool toOtp) {
    setState(() => _isOtpStep = toOtp);
    if (toOtp) {
      _startTimer();
    } else {
      _countdownTimer?.cancel();
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _phoneController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _formattedTimer {
    final mins = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final secs = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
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
                      size: 44,
                      onPressed: () {
                        if (_isOtpStep) {
                          _switchStep(false);
                        } else {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                    SegmentedPillBar(
                      labels: const ['1. Mobile', '2. OTP'],
                      selectedIndex: _isOtpStep ? 1 : 0,
                      onChanged: (idx) => _switchStep(idx == 1),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),

                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.gutterLg,
                    ),
                    child: _isOtpStep
                        ? _buildOtpStep(state)
                        : _buildMobileStep(state),
                  ),
                ),

                // Footer
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          if (!_isOtpStep) {
                            if (!state.acceptedTerms) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please accept the Terms of Service and Privacy Policy.',
                                  ),
                                ),
                              );
                              return;
                            }
                            state.setPhone(
                              _countryCode,
                              _phoneController.text.trim(),
                            );
                            _switchStep(true);
                          } else {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => const ProfileSetupScreen(),
                              ),
                            );
                          }
                        },
                        child: Text(
                          _isOtpStep ? 'Verify & Continue' : 'Continue to OTP',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: AppTypography.bodySm(),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const LoginResetScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Log In',
                              style: AppTypography.labelMd(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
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

  Widget _buildMobileStep(HairWiseState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create Your Account',
          style: AppTypography.headlineLgMobile(),
        ),
        const SizedBox(height: AppSpacing.gutterXs),
        Text(
          'Enter your mobile number to receive a 6-digit verification code.',
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterLg),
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
              Text('Mobile Number', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              Row(
                children: [
                  SizedBox(
                    width: 88,
                    child: DropdownButtonFormField<String>(
                      initialValue: _countryCode,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.surfaceContainerLow,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterXs,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                          borderSide:
                              const BorderSide(color: AppColors.outline),
                        ),
                      ),
                      style: AppTypography.monoMd(),
                      // Keep the initial selection in sync with the available
                      // menu items. Flutter asserts when initialValue does not
                      // match exactly one DropdownMenuItem value.
                      items: const ['+977', '+91', '+1', '+44']
                          .map(
                              (c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _countryCode = val);
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterXs),
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      style: AppTypography.monoMd(),
                      decoration: const InputDecoration(
                        hintText: 'Enter 10-digit number',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              InkWell(
                onTap: () => state.setAcceptedTerms(!state.acceptedTerms),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: state.acceptedTerms,
                        activeColor: AppColors.primary,
                        onChanged: (v) => state.setAcceptedTerms(v ?? false),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterXs),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: AppTypography.bodySm(),
                          children: [
                            const TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Terms of Service',
                              style: AppTypography.labelSm(
                                color: AppColors.primary,
                              ).copyWith(decoration: TextDecoration.underline),
                            ),
                            const TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: AppTypography.labelSm(
                                color: AppColors.primary,
                              ).copyWith(decoration: TextDecoration.underline),
                            ),
                            const TextSpan(text: '.'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOtpStep(HairWiseState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Verify Mobile Number',
          style: AppTypography.headlineLgMobile(),
        ),
        const SizedBox(height: AppSpacing.gutterXs),
        RichText(
          text: TextSpan(
            style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
            children: [
              const TextSpan(text: 'Enter the 6-digit code sent to '),
              TextSpan(
                text: '${state.countryCode} ${state.phoneNumber}',
                style: AppTypography.monoSm(color: AppColors.onSurface),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterLg),
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            children: [
              Row(
                children: List.generate(6, (i) {
                  final hasValue = _otpControllers[i].text.isNotEmpty;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: i < 5 ? AppSpacing.gutterXs : 0,
                      ),
                      child: SizedBox(
                        height: 52,
                        child: TextField(
                          controller: _otpControllers[i],
                          focusNode: _otpFocusNodes[i],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: AppTypography.monoMd(
                            color: AppColors.onSurface,
                          ).copyWith(fontSize: 18, fontWeight: FontWeight.w700),
                          decoration: InputDecoration(
                            counterText: '',
                            hintText: '•',
                            filled: true,
                            fillColor: hasValue
                                ? AppColors.surfaceVariant
                                : AppColors.surface,
                            contentPadding: EdgeInsets.zero,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppRadii.md),
                              borderSide: BorderSide(
                                color: hasValue
                                    ? AppColors.primary
                                    : AppColors.outline,
                                width: hasValue ? 2 : 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppRadii.md),
                              borderSide: const BorderSide(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {});
                            if (value.isNotEmpty && i < 5) {
                              _otpFocusNodes[i + 1].requestFocus();
                            } else if (value.isEmpty && i > 0) {
                              _otpFocusNodes[i - 1].requestFocus();
                            }
                          },
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: _secondsRemaining == 0 ? _startTimer : null,
                    child: RichText(
                      text: TextSpan(
                        style: AppTypography.bodySm(),
                        children: [
                          TextSpan(
                            text: _secondsRemaining == 0
                                ? 'Resend OTP now'
                                : 'Resend in ',
                          ),
                          if (_secondsRemaining > 0)
                            TextSpan(
                              text: _formattedTimer,
                              style: AppTypography.monoSm(
                                color: AppColors.primary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _switchStep(false),
                    child: Text(
                      'Change mobile number',
                      style: AppTypography.labelMd(color: AppColors.primary)
                          .copyWith(decoration: TextDecoration.underline),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
