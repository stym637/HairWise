import 'package:material_ui/material_ui.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'main_shell_screen.dart';
import 'mobile_register_otp_screen.dart';

class LoginResetScreen extends StatefulWidget {
  final bool startInResetMode;

  const LoginResetScreen({super.key, this.startInResetMode = false});

  @override
  State<LoginResetScreen> createState() => _LoginResetScreenState();
}

class _LoginResetScreenState extends State<LoginResetScreen> {
  late bool _isResetMode;
  final _loginPhoneController = TextEditingController(text: '+977 98765 43210');
  final _loginPasswordController = TextEditingController(text: 'hairwise2026');
  final _resetPhoneController = TextEditingController(text: '+977 98765 43210');
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isResetMode = widget.startInResetMode;
  }

  @override
  void dispose() {
    _loginPhoneController.dispose();
    _loginPasswordController.dispose();
    _resetPhoneController.dispose();
    _newPassController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_isResetMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password updated! Logged in to HairWise.'),
        ),
      );
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShellScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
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
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    SegmentedPillBar(
                      labels: const ['Log In', 'Reset Password'],
                      selectedIndex: _isResetMode ? 1 : 0,
                      onChanged: (idx) =>
                          setState(() => _isResetMode = idx == 1),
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
                    child: _isResetMode ? _buildResetView() : _buildLoginView(),
                  ),
                ),

                // Footer
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: Column(
                    children: [
                      ElevatedButton(
                        onPressed: _submit,
                        child: Text(
                          _isResetMode
                              ? 'Update Password'
                              : 'Log In to HairWise',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'New to HairWise? ',
                            style: AppTypography.bodySm(),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const MobileRegisterOtpScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Sign Up',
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

  Widget _buildLoginView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome Back', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutterXs),
        Text(
          'Log in to continue your hair-care plan and track your scalp progress.',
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
              TextField(
                controller: _loginPhoneController,
                keyboardType: TextInputType.phone,
                style: AppTypography.monoMd(),
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.call_outlined,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text('Password', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _loginPasswordController,
                obscureText: true,
                style: AppTypography.bodyMd(),
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.lock_outline,
                    size: 20,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => setState(() => _isResetMode = true),
                  child: Text(
                    'Forgot password?',
                    style: AppTypography.labelMd(color: AppColors.primary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResetView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Reset Password', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutterXs),
        Text(
          'Verify your mobile number and set a new secure password.',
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
              Text('Registered Mobile Number', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _resetPhoneController,
                keyboardType: TextInputType.phone,
                style: AppTypography.monoMd(),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text('New Password', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _newPassController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'At least 8 characters',
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text('Confirm New Password', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _confirmPassController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Re-enter password',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
