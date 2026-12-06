import 'package:material_ui/material_ui.dart';

import '../state/app_state.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class AssistantAlertsScreen extends StatefulWidget {
  const AssistantAlertsScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<AssistantAlertsScreen> createState() => _AssistantAlertsScreenState();
}

class _AssistantAlertsScreenState extends State<AssistantAlertsScreen> {
  late int _tab;
  final _msgCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _send(String text) async {
    if (text.trim().isEmpty) return;
    _msgCtrl.clear();
    await HairWiseScope.of(context).sendChatMessage(text);
  }

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);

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
                const SizedBox(width: HairWiseSpacing.gutterXs),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: HairWiseSegmentedPill(
                      tabs: const ['HairWise AI', 'Notifications'],
                      selectedIndex: _tab,
                      onChanged: (i) => setState(() => _tab = i),
                    ),
                  ),
                ),
                const SizedBox(width: HairWiseSpacing.gutterXs),
                const SizedBox(width: 40),
              ],
            ),
            const SizedBox(height: HairWiseSpacing.gutterMd),
            Expanded(
              child: _tab == 0
                  ? _buildChatView(state)
                  : _buildNotificationsView(state),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatView(HairWiseAppState state) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HairWiseSpacing.gutterSm,
            vertical: HairWiseSpacing.gutterXs,
          ),
          decoration: BoxDecoration(
            color: HairWiseColors.primaryContainer,
            borderRadius: BorderRadius.circular(HairWiseRadii.md),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome,
                  size: 18, color: HairWiseColors.primary),
              const SizedBox(width: HairWiseSpacing.gutterXs),
              Expanded(
                child: Text(
                  'HairWise Assistant provides educational guidance, not medical diagnoses.',
                  style: HairWiseTypography.bodySm.copyWith(
                    color: HairWiseColors.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterSm),
        Expanded(
          child: ListView.separated(
            itemCount: state.messages.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: HairWiseSpacing.gutterSm),
            itemBuilder: (context, idx) {
              final msg = state.messages[idx];
              final isUser = msg.sender == 'user';
              return Align(
                alignment:
                    isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 300),
                  child: Container(
                    padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
                    decoration: BoxDecoration(
                      color: isUser
                          ? HairWiseColors.primary
                          : HairWiseColors.surface,
                      borderRadius: BorderRadius.circular(HairWiseRadii.lg),
                      border: isUser
                          ? null
                          : Border.all(color: HairWiseColors.outlineVariant),
                    ),
                    child: Text(
                      msg.message,
                      style: HairWiseTypography.bodyMd.copyWith(
                        color: isUser
                            ? HairWiseColors.onPrimary
                            : HairWiseColors.onSurface,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterSm),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _quickChip('Why might my hair be thinning?'),
              const SizedBox(width: HairWiseSpacing.gutterXs),
              _quickChip('Healthy scalp habits?'),
            ],
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterSm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _msgCtrl,
                onSubmitted: _send,
                decoration: InputDecoration(
                  hintText: 'Ask HairWise Assistant...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HairWiseRadii.full),
                    borderSide:
                        const BorderSide(color: HairWiseColors.outline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HairWiseRadii.full),
                    borderSide:
                        const BorderSide(color: HairWiseColors.outline),
                  ),
                ),
              ),
            ),
            const SizedBox(width: HairWiseSpacing.gutterXs),
            InkWell(
              onTap: () => _send(_msgCtrl.text),
              borderRadius: BorderRadius.circular(HairWiseRadii.full),
              child: Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: HairWiseColors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.send,
                  size: 20,
                  color: HairWiseColors.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _quickChip(String prompt) {
    return ActionChip(
      label: Text(
        prompt,
        style: HairWiseTypography.labelSm.copyWith(color: HairWiseColors.primary),
      ),
      backgroundColor: HairWiseColors.surface,
      side: const BorderSide(color: HairWiseColors.outlineVariant),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HairWiseRadii.full),
      ),
      onPressed: () => _send(prompt),
    );
  }

  Widget _buildNotificationsView(HairWiseAppState state) {
    return ListView(
      children: [
        Text('Notifications', style: HairWiseTypography.headlineMd),
        const SizedBox(height: HairWiseSpacing.gutterSm),
        ...state.notifications.map((n) {
          final icon = switch (n.iconName) {
            'photo_camera' => Icons.photo_camera,
            'bedtime' => Icons.bedtime_outlined,
            'event_available' => Icons.event_available,
            _ => Icons.notifications_outlined,
          };
          return Padding(
            padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterSm),
            child: InkWell(
              onTap: () => state.markNotificationRead(n.id),
              borderRadius: BorderRadius.circular(HairWiseRadii.lg),
              child: Container(
                padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
                decoration: BoxDecoration(
                  color: HairWiseColors.surface,
                  borderRadius: BorderRadius.circular(HairWiseRadii.lg),
                  border: Border(
                    left: BorderSide(
                      color: n.isRead
                          ? HairWiseColors.outlineVariant
                          : HairWiseColors.primary,
                      width: n.isRead ? 1 : 4,
                    ),
                    top: const BorderSide(color: HairWiseColors.outlineVariant),
                    right:
                        const BorderSide(color: HairWiseColors.outlineVariant),
                    bottom:
                        const BorderSide(color: HairWiseColors.outlineVariant),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: n.isRead
                            ? HairWiseColors.surfaceContainer
                            : HairWiseColors.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(icon, size: 18, color: HairWiseColors.primary),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(n.title, style: HairWiseTypography.titleSm),
                              Text(n.timeLabel,
                                  style: HairWiseTypography.monoSm),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(n.body, style: HairWiseTypography.bodySm),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
