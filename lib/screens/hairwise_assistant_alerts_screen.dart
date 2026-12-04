import 'package:material_ui/material_ui.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';

class HairWiseAssistantAlertsScreen extends StatefulWidget {
  final int initialTab; // 0 = HairWise AI, 1 = Notifications

  const HairWiseAssistantAlertsScreen({super.key, this.initialTab = 0});

  @override
  State<HairWiseAssistantAlertsScreen> createState() =>
      _HairWiseAssistantAlertsScreenState();
}

class _HairWiseAssistantAlertsScreenState
    extends State<HairWiseAssistantAlertsScreen> {
  late int _hubTab;
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _hubTab = widget.initialTab;
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(HairWiseState state, [String? preset]) {
    final text = preset ?? _messageController.text;
    if (text.trim().isEmpty) return;
    state.sendAssistantMessage(text);
    if (preset == null) _messageController.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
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
                    SegmentedPillBar(
                      labels: const ['HairWise AI', 'Notifications'],
                      selectedIndex: _hubTab,
                      onChanged: (idx) => setState(() => _hubTab = idx),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),

                // Body
                Expanded(
                  child: _hubTab == 0
                      ? _buildChatView(state)
                      : _buildNotificationsView(state),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatView(HairWiseState state) {
    return Column(
      children: [
        // Disclaimer Banner
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterSm,
            vertical: AppSpacing.gutterXs,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer,
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.auto_awesome,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.gutterXs),
              Expanded(
                child: Text(
                  'HairWise Assistant provides educational guidance, not medical diagnoses.',
                  style: AppTypography.bodySm(
                    color: AppColors.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterSm),

        // Chat Feed
        Expanded(
          child: ListView.separated(
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterXs),
            itemCount: state.chatMessages.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: AppSpacing.gutterSm),
            itemBuilder: (context, i) {
              final msg = state.chatMessages[i];
              return Align(
                alignment:
                    msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 300),
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.gutterMd),
                    decoration: BoxDecoration(
                      color: msg.isUser ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: msg.isUser
                          ? null
                          : Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Text(
                      msg.text,
                      style: AppTypography.bodyMd(
                        color: msg.isUser
                            ? AppColors.onPrimary
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.gutterSm),

        // Quick Prompts + Input
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _QuickPromptChip(
                label: 'Why might my hair be thinning?',
                onTap: () =>
                    _sendMessage(state, 'Why might my hair be thinning?'),
              ),
              const SizedBox(width: AppSpacing.gutterXs),
              _QuickPromptChip(
                label: 'Healthy scalp habits?',
                onTap: () => _sendMessage(state, 'Healthy scalp habits?'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                onSubmitted: (_) => _sendMessage(state),
                style: AppTypography.bodyMd(),
                decoration: InputDecoration(
                  hintText: 'Ask HairWise Assistant...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.full),
                    borderSide: const BorderSide(color: AppColors.outline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.full),
                    borderSide: const BorderSide(color: AppColors.outline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.full),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.gutterXs),
            InkWell(
              onTap: () => _sendMessage(state),
              borderRadius: BorderRadius.circular(AppRadii.full),
              child: Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.send_rounded,
                  size: 20,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNotificationsView(HairWiseState state) {
    return ListView(
      children: [
        Text('Notifications', style: AppTypography.headlineMd()),
        const SizedBox(height: AppSpacing.gutterSm),
        for (final item in state.notifications) ...[
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutterMd),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              border: Border(
                left: BorderSide(
                  color: item.isHighlighted
                      ? AppColors.primary
                      : AppColors.outlineVariant,
                  width: item.isHighlighted ? 4 : 1,
                ),
                top: const BorderSide(color: AppColors.outlineVariant),
                right: const BorderSide(color: AppColors.outlineVariant),
                bottom: const BorderSide(color: AppColors.outlineVariant),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: item.isHighlighted
                        ? AppColors.primaryContainer
                        : AppColors.surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    item.icon,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item.title, style: AppTypography.titleSm()),
                          Text(item.timeAgo, style: AppTypography.monoSm()),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(item.body, style: AppTypography.bodySm()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gutterSm),
        ],
      ],
    );
  }
}

class _QuickPromptChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QuickPromptChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.full),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterSm,
          vertical: AppSpacing.gutterXs,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.full),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTypography.labelSm(color: AppColors.primary),
        ),
      ),
    );
  }
}
