import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class MobileRegisterOtpScreen extends StatefulWidget {
  const MobileRegisterOtpScreen({super.key});

  @override
  State<MobileRegisterOtpScreen> createState() => _MobileRegisterOtpScreenState();
}

class _MobileRegisterOtpScreenState extends State<MobileRegisterOtpScreen> {
  int _step = 0; // 0 = Mobile, 1 = OTP
  String _countryCode = '+977';
  bool _acceptedTerms = true;
  bool _submitting = false;
  int _secondsLeft = 42;
  Timer? _countdown;

  final _mobileCtrl = TextEditingController(text: '98412 34567');
  final List<TextEditingController> _otpCtrls = [
    TextEditingController(text: '4'),
    TextEditingController(text: '8'),
    TextEditingController(text: '2'),
    TextEditingController(text: '9'),
    TextEditingController(),
    TextEditingController(),
  ];
  final List<FocusNode> _otpFocus = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    _countdown?.cancel();
    _mobileCtrl.dispose();
    for (final c in _otpCtrls) {
      c.dispose();
    }
    for (final f in _otpFocus) {
      f.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _countdown?.cancel();
    setState(() => _secondsLeft = 42);
    _countdown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  Future<void> _onPrimaryPressed() async {
    final state = HairWiseScope.of(context);
    if (_step == 0) {
      if (!_acceptedTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please accept the Terms and Privacy Policy.')),
        );
        return;
      }
      String? devOtp;
      setState(() => _submitting = true);
      try {
        devOtp = await state.api.sendOtp(
          countryCode: _countryCode,
          mobileNumber: _mobileCtrl.text,
        );
      } catch (_) {
        // Allows continuing UI preview when FastAPI server is offline locally.
      }
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _step = 1;
      });
      if (devOtp != null && devOtp.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Dev verification code: $devOtp')),
        );
      }
      _startTimer();
      return;
    }

    final code = _otpCtrls.map((e) => e.text.trim()).join();
    if (code.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter all 6 OTP digits.')),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final res = await state.api.verifyOtp(
        countryCode: _countryCode,
        mobileNumber: _mobileCtrl.text,
        otpCode: code,
      );
      await state.setAuthSession(
        (res['access_token'] ?? '').toString(),
        countryCode: _countryCode,
        mobile: _mobileCtrl.text,
      );
    } catch (_) {
      await state.setAuthSession(
        'local-session',
        countryCode: _countryCode,
        mobile: _mobileCtrl.text,
      );
    }
    if (!mounted) return;
    setState(() => _submitting = false);
    Navigator.of(context).pushReplacementNamed(HairWiseRoutes.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    final formattedTimer = '00:${_secondsLeft.toString().padLeft(2, '0')}';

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
                  size: 44,
                  onPressed: () {
                    if (_step == 1) {
                      setState(() => _step = 0);
                    } else {
                      Navigator.of(context).maybePop();
                    }
                  },
                ),
                HairWiseSegmentedPill(
                  tabs: const ['1. Mobile', '2. OTP'],
                  selectedIndex: _step,
                  onChanged: (idx) {
                    setState(() => _step = idx);
                    if (idx == 1) _startTimer();
                  },
                ),
                const SizedBox(width: 44),
              ],
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: _step == 0 ? _buildMobileStep() : _buildOtpStep(formattedTimer),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterMd),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: _submitting ? null : _onPrimaryPressed,
                    child: _submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: HairWiseColors.onPrimary,
                            ),
                          )
                        : Text(_step == 0 ? 'Continue to OTP' : 'Verify & Continue'),
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account? ', style: HairWiseTypography.bodySm),
                      GestureDetector(
                        onTap: () => Navigator.of(context)
                            .pushReplacementNamed(HairWiseRoutes.loginReset),
                        child: Text(
                          'Log In',
                          style: HairWiseTypography.bodySm.copyWith(
                            color: HairWiseColors.primary,
                            fontWeight: FontWeight.w600,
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
    );
  }

  Widget _buildMobileStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Create Your Account', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: HairWiseSpacing.gutterXs),
        Text(
          'Enter your mobile number to receive a 6-digit verification code.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterLg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Mobile Number', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutter2xs),
                Row(
                  children: [
                    SizedBox(
                      width: 88,
                      child: DropdownButtonFormField<String>(
                        initialValue: _countryCode,
                        decoration: const InputDecoration(
                          fillColor: HairWiseColors.surfaceContainerLow,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: HairWiseSpacing.gutterXs,
                            vertical: 12,
                          ),
                        ),
                        style: HairWiseTypography.monoMd,
                        items: const [
                          DropdownMenuItem(value: '+977', child: Text('+977')),
                          DropdownMenuItem(value: '+91', child: Text('+91')),
                          DropdownMenuItem(value: '+1', child: Text('+1')),
                          DropdownMenuItem(value: '+44', child: Text('+44')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => _countryCode = val);
                        },
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterXs),
                    Expanded(
                      child: TextField(
                        controller: _mobileCtrl,
                        keyboardType: TextInputType.phone,
                        style: HairWiseTypography.monoMd,
                        decoration: const InputDecoration(
                          hintText: 'Enter 10-digit number',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                InkWell(
                  onTap: () => setState(() => _acceptedTerms = !_acceptedTerms),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _acceptedTerms,
                        activeColor: HairWiseColors.primary,
                        onChanged: (v) => setState(() => _acceptedTerms = v ?? false),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text.rich(
                            TextSpan(
                              text: 'I agree to the ',
                              style: HairWiseTypography.bodySm,
                              children: const [
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    color: HairWiseColors.primary,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: ' and '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(
                                    color: HairWiseColors.primary,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: '.'),
                              ],
                            ),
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
      ],
    );
  }

  Widget _buildOtpStep(String formattedTimer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Verify Mobile Number', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: HairWiseSpacing.gutterXs),
        Text.rich(
          TextSpan(
            text: 'Enter the 6-digit code sent to ',
            style: HairWiseTypography.bodyMd,
            children: [
              TextSpan(
                text: '$_countryCode ${_mobileCtrl.text}',
                style: HairWiseTypography.monoSm.copyWith(
                  color: HairWiseColors.onSurface,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterLg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            child: Column(
              children: [
                Row(
                  children: List.generate(6, (i) {
                    final filled = _otpCtrls[i].text.isNotEmpty;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: i == 5 ? 0 : 6),
                        child: SizedBox(
                          height: 52,
                          child: TextField(
                            controller: _otpCtrls[i],
                            focusNode: _otpFocus[i],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            style: HairWiseTypography.monoMd.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              counterText: '',
                              hintText: '•',
                              filled: true,
                              fillColor: filled
                                  ? HairWiseColors.surfaceVariant
                                  : HairWiseColors.surface,
                              contentPadding: EdgeInsets.zero,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(HairWiseRadii.md),
                                borderSide: BorderSide(
                                  color: filled
                                      ? HairWiseColors.primary
                                      : HairWiseColors.outline,
                                  width: filled ? 2 : 1,
                                ),
                              ),
                            ),
                            onChanged: (val) {
                              setState(() {});
                              if (val.isNotEmpty && i < 5) {
                                _otpFocus[i + 1].requestFocus();
                              } else if (val.isEmpty && i > 0) {
                                _otpFocus[i - 1].requestFocus();
                              }
                            },
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: HairWiseSpacing.gutterLg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: _secondsLeft > 0 ? 'Resend in ' : 'Code expired • ',
                        style: HairWiseTypography.bodySm,
                        children: [
                          if (_secondsLeft > 0)
                            TextSpan(
                              text: formattedTimer,
                              style: HairWiseTypography.monoSm.copyWith(
                                color: HairWiseColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            )
                          else
                            const TextSpan(
                              text: 'Resend',
                              style: TextStyle(
                                color: HairWiseColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _step = 0),
                      child: Text(
                        'Change mobile number',
                        style: HairWiseTypography.labelMd.copyWith(
                          color: HairWiseColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
