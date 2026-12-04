import 'package:material_ui/material_ui.dart';
import '../constants/app_images.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'hair_questionnaire_screen.dart';
import 'login_reset_screen.dart';
import 'profile_setup_screen.dart';
import 'welcome_screen.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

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
            // User Identity Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryContainer,
                        width: 2,
                      ),
                    ),
                    child: const HairWiseImage(
                      imageUrl: AppImages.avatarSatyam,
                      width: 64,
                      height: 64,
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppRadii.full),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.fullName,
                          style: AppTypography.headlineSm(),
                        ),
                        Text(
                          '${state.countryCode} ${state.phoneNumber}',
                          style: AppTypography.monoSm(),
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
                            '${state.hairType} • ${state.primaryConcern}',
                            style: AppTypography.labelSm(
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
            const SizedBox(height: AppSpacing.gutterLg),

            // Profile Actions
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.edit_outlined,
                    iconColor: AppColors.primary,
                    title: 'Edit Personal & Lifestyle Profile',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              const ProfileSetupScreen(returnOnSave: true),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, color: AppColors.outlineVariant),
                  _SettingsTile(
                    icon: Icons.assignment_outlined,
                    iconColor: AppColors.primary,
                    title: 'Edit Hair & Scalp Questionnaire',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              const HairQuestionnaireScreen(returnOnSave: true),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Preferences & Settings
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.lg),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterMd,
                      vertical: AppSpacing.gutterXs,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.notifications_active_outlined,
                          size: 20,
                          color: AppColors.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
                        Expanded(
                          child: Text(
                            'Routine & Scan Reminders',
                            style: AppTypography.titleSm(),
                          ),
                        ),
                        Switch(
                          value: state.remindersEnabled,
                          activeThumbColor: AppColors.primary,
                          onChanged: state.setRemindersEnabled,
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.outlineVariant),
                  _SettingsTile(
                    icon: Icons.lock_outline,
                    iconColor: AppColors.onSurfaceVariant,
                    title: 'Change Password & Privacy',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              const LoginResetScreen(startInResetMode: true),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1, color: AppColors.outlineVariant),
                  _SettingsTile(
                    icon: Icons.help_outline,
                    iconColor: AppColors.onSurfaceVariant,
                    title: 'Help, About HairWise & Terms',
                    onTap: () {
                      showDialog<void>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('About HairWise'),
                          content: const Text(
                            'HairWise is an AI-assisted hair & scalp wellness companion designed for educational guidance and routine tracking. It is not a medical diagnosis.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(ctx).pop(),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterLg),

            // Log Out Button
            InkWell(
              onTap: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                  (route) => false,
                );
              },
              borderRadius: BorderRadius.circular(AppRadii.md),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.errorContainer,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.logout_rounded,
                      size: 20,
                      color: AppColors.onErrorContainer,
                    ),
                    const SizedBox(width: AppSpacing.gutterXs),
                    Text(
                      'Log Out',
                      style: AppTypography.labelLg(
                        color: AppColors.onErrorContainer,
                      ),
                    ),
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

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.gutterMd),
        child: Row(
          children: [
            Icon(icon, size: 20, color: iconColor),
            const SizedBox(width: AppSpacing.gutterSm),
            Expanded(child: Text(title, style: AppTypography.titleSm())),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: AppColors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
