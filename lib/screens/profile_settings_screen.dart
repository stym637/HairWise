import 'package:material_ui/material_ui.dart';

import '../constants/hairwise_assets.dart';
import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);
    final profile = state.profile;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterLg,
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterXl,
      ),
      child: Column(
        children: [
          // USER IDENTITY
          Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: HairWiseColors.primaryContainer,
                        width: 2,
                      ),
                    ),
                    child: const HairWiseNetworkImage(
                      url: HairWiseAssets.avatarSatyam,
                      width: 64,
                      height: 64,
                      borderRadius: HairWiseRadii.full,
                    ),
                  ),
                  const SizedBox(width: HairWiseSpacing.gutterMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.fullName,
                            style: HairWiseTypography.headlineSm),
                        Text(
                          '${profile.countryCode} ${profile.mobileNumber}',
                          style: HairWiseTypography.monoSm,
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
                            '${profile.hairType} • ${state.questionnaire.primaryConcern}',
                            style: HairWiseTypography.labelSm.copyWith(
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
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // PROFILE ACTIONS
          Card(
            child: Column(
              children: [
                _SettingsRow(
                  icon: Icons.edit_outlined,
                  iconColor: HairWiseColors.primary,
                  title: 'Edit Personal & Lifestyle Profile',
                  onTap: () => Navigator.of(context)
                      .pushNamed(HairWiseRoutes.profileSetup),
                ),
                const Divider(height: 1, color: HairWiseColors.outlineVariant),
                _SettingsRow(
                  icon: Icons.assignment_outlined,
                  iconColor: HairWiseColors.primary,
                  title: 'Edit Hair & Scalp Questionnaire',
                  onTap: () => Navigator.of(context)
                      .pushNamed(HairWiseRoutes.hairQuestionnaire),
                ),
              ],
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // PREFERENCES & SETTINGS
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HairWiseSpacing.gutterMd,
                    vertical: HairWiseSpacing.gutterXs,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.notifications_active_outlined,
                        size: 20,
                        color: HairWiseColors.onSurfaceVariant,
                      ),
                      const SizedBox(width: HairWiseSpacing.gutterSm),
                      Expanded(
                        child: Text(
                          'Routine & Scan Reminders',
                          style: HairWiseTypography.titleSm,
                        ),
                      ),
                      Switch(
                        value: profile.remindersEnabled,
                        activeThumbColor: HairWiseColors.primary,
                        onChanged: (v) => state.saveProfile(
                          profile.copyWith(remindersEnabled: v),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: HairWiseColors.outlineVariant),
                _SettingsRow(
                  icon: Icons.lock_outline,
                  iconColor: HairWiseColors.onSurfaceVariant,
                  title: 'Change Password & Privacy',
                  onTap: () => Navigator.of(context)
                      .pushNamed(HairWiseRoutes.loginReset),
                ),
                const Divider(height: 1, color: HairWiseColors.outlineVariant),
                _SettingsRow(
                  icon: Icons.help_outline,
                  iconColor: HairWiseColors.onSurfaceVariant,
                  title: 'Help, About HairWise & Terms',
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('About HairWise'),
                      content: const Text(
                        'HairWise is an AI-assisted hair wellness companion. All insights are educational and do not replace clinical dermatology advice.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HairWiseSpacing.gutterLg),

          // LOG OUT
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () async {
                await state.logout();
                if (!context.mounted) return;
                Navigator.of(context).pushNamedAndRemoveUntil(
                  HairWiseRoutes.welcome,
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: HairWiseColors.errorContainer,
                foregroundColor: HairWiseColors.onErrorContainer,
                elevation: 0,
              ),
              icon: const Icon(Icons.logout, size: 20),
              label: const Text('Log Out'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
        child: Row(
          children: [
            Icon(icon, size: 20, color: iconColor),
            const SizedBox(width: HairWiseSpacing.gutterSm),
            Expanded(child: Text(title, style: HairWiseTypography.titleSm)),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: HairWiseColors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
