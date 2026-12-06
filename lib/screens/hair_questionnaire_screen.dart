import 'package:material_ui/material_ui.dart';

import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class HairQuestionnaireScreen extends StatefulWidget {
  const HairQuestionnaireScreen({super.key});

  @override
  State<HairQuestionnaireScreen> createState() => _HairQuestionnaireScreenState();
}

class _HairQuestionnaireScreenState extends State<HairQuestionnaireScreen> {
  int _step = 1; // 1..3

  String _concern = 'Hair thinning';
  String _duration = '3–6 months';
  String _fallFrequency = 'Noticeable daily shedding (50–100 strands)';
  bool _scalpItching = false;
  String _dandruffDryness = 'Mild';
  String _familyHistory = 'Yes';
  String _washFrequency = '3x / week';
  String _priorSpecialist = 'No, first time';
  bool _initialized = false;

  static const _fallFrequencyOptions = [
    'Noticeable daily shedding (50–100 strands)',
    'Mild seasonal shedding',
    'Heavy shedding during washing',
  ];
  static const _washFrequencyOptions = ['3x / week', 'Daily', '1–2x / week'];
  static const _priorSpecialistOptions = ['No, first time', 'Yes, previously'];

  String _matchOption(String raw, List<String> allowed) {
    if (allowed.contains(raw)) return raw;
    final normalized = raw.replaceAll('–', '-').trim();
    for (final opt in allowed) {
      if (opt.replaceAll('–', '-').trim() == normalized) {
        return opt;
      }
    }
    return allowed.first;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final q = HairWiseScope.of(context).questionnaire;
      _concern = q.primaryConcern;
      _duration = q.duration;
      _fallFrequency = _matchOption(q.hairFallFrequency, _fallFrequencyOptions);
      _scalpItching = q.scalpItching;
      _dandruffDryness = q.dandruffDryness;
      _familyHistory = q.familyHistory;
      _washFrequency = _matchOption(q.washFrequency, _washFrequencyOptions);
      _priorSpecialist = _matchOption(q.priorSpecialist, _priorSpecialistOptions);
      _initialized = true;
    }
  }

  Future<void> _onNext() async {
    if (_step < 3) {
      setState(() => _step += 1);
      return;
    }
    final state = HairWiseScope.of(context);
    await state.saveQuestionnaire(
      state.questionnaire.copyWith(
        primaryConcern: _concern,
        duration: _duration,
        hairFallFrequency: _fallFrequency,
        scalpItching: _scalpItching,
        dandruffDryness: _dandruffDryness,
        familyHistory: _familyHistory,
        washFrequency: _washFrequency,
        priorSpecialist: _priorSpecialist,
      ),
    );
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      HairWiseRoutes.mainShell,
      (route) => false,
    );
  }

  void _onBack() {
    if (_step > 1) {
      setState(() => _step -= 1);
    } else {
      Navigator.of(context).maybePop();
    }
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
                HairWiseCircleBackButton(onPressed: _onBack),
                Text(
                  _step == 3 ? 'Review • 3/3' : 'Hair Test • $_step/3',
                  style: HairWiseTypography.monoSm.copyWith(
                    color: HairWiseColors.primary,
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => _step = 3),
                  child: Text(
                    'Review',
                    style: HairWiseTypography.labelSm.copyWith(
                      color: HairWiseColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HairWiseSpacing.gutterSm),
            ClipRRect(
              borderRadius: BorderRadius.circular(HairWiseRadii.full),
              child: LinearProgressIndicator(
                value: _step / 3.0,
                minHeight: 8,
                backgroundColor: HairWiseColors.surfaceContainerHigh,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(HairWiseColors.primary),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: HairWiseSpacing.gutterMd,
                ),
                child: _step == 1
                    ? _buildStep1()
                    : _step == 2
                        ? _buildStep2()
                        : _buildReviewStep(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterMd),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: OutlinedButton(
                      onPressed: _onBack,
                      child: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: HairWiseSpacing.gutterSm),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _onNext,
                      child: Text(
                        _step == 3 ? 'Submit & Go to Dashboard' : 'Continue',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1() {
    const concerns = [
      (label: 'Hair thinning', icon: Icons.spa),
      (label: 'Hair fall', icon: Icons.water_drop),
      (label: 'Receding hairline', icon: Icons.face),
      (label: 'Dandruff / Scalp', icon: Icons.grain),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What is your primary hair concern?',
          style: HairWiseTypography.headlineLgMobile,
        ),
        const SizedBox(height: 4),
        Text(
          'Select the concern that matters most to you right now.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: HairWiseSpacing.gutterXs,
          crossAxisSpacing: HairWiseSpacing.gutterXs,
          childAspectRatio: 1.85,
          children: concerns.map((item) {
            final selected = _concern == item.label;
            return InkWell(
              onTap: () => setState(() => _concern = item.label),
              borderRadius: BorderRadius.circular(HairWiseRadii.lg),
              child: Container(
                padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
                decoration: BoxDecoration(
                  color: selected
                      ? HairWiseColors.primaryContainer
                      : HairWiseColors.surface,
                  borderRadius: BorderRadius.circular(HairWiseRadii.lg),
                  border: Border.all(
                    color: selected
                        ? HairWiseColors.primary
                        : HairWiseColors.outlineVariant,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      size: 22,
                      color: selected
                          ? HairWiseColors.primary
                          : HairWiseColors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label,
                      style: HairWiseTypography.titleSm.copyWith(
                        color: selected
                            ? HairWiseColors.onPrimaryContainer
                            : HairWiseColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How long have you noticed this?',
                  style: HairWiseTypography.labelMd,
                ),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: HairWiseSpacing.gutterXs,
                  crossAxisSpacing: HairWiseSpacing.gutterXs,
                  childAspectRatio: 3.3,
                  children: ['< 3 months', '3–6 months', '6–12 months', '1+ year']
                      .map((d) {
                    final selected = _duration == d;
                    return InkWell(
                      onTap: () => setState(() => _duration = d),
                      borderRadius: BorderRadius.circular(HairWiseRadii.md),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? HairWiseColors.primaryContainer
                              : HairWiseColors.surface,
                          borderRadius: BorderRadius.circular(HairWiseRadii.md),
                          border: Border.all(
                            color: selected
                                ? HairWiseColors.primary
                                : HairWiseColors.outlineVariant,
                            width: selected ? 2 : 1,
                          ),
                        ),
                        child: Text(
                          d,
                          style: HairWiseTypography.labelSm.copyWith(
                            color: selected
                                ? HairWiseColors.onPrimaryContainer
                                : HairWiseColors.onSurface,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Scalp & Hair History', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: 4),
        Text(
          'Quick details on shedding, scalp comfort, and family history.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hair fall frequency', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutter2xs),
                DropdownButtonFormField<String>(
                  initialValue: _fallFrequency,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'Noticeable daily shedding (50–100 strands)',
                      child: Text('Noticeable daily shedding (50–100 strands)'),
                    ),
                    DropdownMenuItem(
                      value: 'Mild seasonal shedding',
                      child: Text('Mild seasonal shedding'),
                    ),
                    DropdownMenuItem(
                      value: 'Heavy shedding during washing',
                      child: Text('Heavy shedding during washing'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _fallFrequency = v);
                  },
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Scalp itching?', style: HairWiseTypography.labelSm),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _miniChip(
                                'Yes',
                                _scalpItching,
                                () => setState(() => _scalpItching = true),
                              ),
                              const SizedBox(width: 4),
                              _miniChip(
                                'No',
                                !_scalpItching,
                                () => setState(() => _scalpItching = false),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dandruff / Dryness?',
                              style: HairWiseTypography.labelSm),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _miniChip(
                                'Mild',
                                _dandruffDryness == 'Mild',
                                () => setState(() => _dandruffDryness = 'Mild'),
                              ),
                              const SizedBox(width: 4),
                              _miniChip(
                                'None',
                                _dandruffDryness == 'None',
                                () => setState(() => _dandruffDryness = 'None'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Text(
                  'Does hair loss run in your family?',
                  style: HairWiseTypography.labelMd,
                ),
                const SizedBox(height: HairWiseSpacing.gutter2xs),
                Row(
                  children: ['Yes', 'No', 'Not sure'].map((opt) {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: opt == 'Not sure' ? 0 : 8),
                        child: _miniBox(
                          opt,
                          _familyHistory == opt,
                          () => setState(() => _familyHistory = opt),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Wash frequency', style: HairWiseTypography.labelSm),
                          const SizedBox(height: 4),
                          DropdownButtonFormField<String>(
                            initialValue: _washFrequency,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                  value: '3x / week', child: Text('3x / week')),
                              DropdownMenuItem(value: 'Daily', child: Text('Daily')),
                              DropdownMenuItem(
                                  value: '1–2x / week', child: Text('1–2x / week')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _washFrequency = v);
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Prior specialist visit?',
                              style: HairWiseTypography.labelSm),
                          const SizedBox(height: 4),
                          DropdownButtonFormField<String>(
                            initialValue: _priorSpecialist,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                  value: 'No, first time',
                                  child: Text('No, first time')),
                              DropdownMenuItem(
                                  value: 'Yes, previously',
                                  child: Text('Yes, previously')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _priorSpecialist = v);
                            },
                          ),
                        ],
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

  Widget _buildReviewStep() {
    final scalpDesc =
        '${_dandruffDryness == 'None' ? 'No dryness' : 'Mild dryness'}, ${_scalpItching ? 'itching reported' : 'no itching'}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Review Your Answers', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: 4),
        Text(
          'Confirm your details before generating your personalised dashboard.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            child: Column(
              children: [
                _reviewRow('Primary Concern', _concern),
                _reviewRow('Duration', _duration),
                _reviewRow('Scalp Condition', scalpDesc),
                _reviewRow('Family History', _familyHistory),
                _reviewRow('Wash Frequency', _washFrequency, isLast: true),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _reviewRow(String label, String value, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: HairWiseSpacing.gutterXs),
      decoration: isLast
          ? null
          : const BoxDecoration(
              border: Border(bottom: BorderSide(color: HairWiseColors.outlineVariant)),
            ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: HairWiseTypography.bodySm),
          Text(value, style: HairWiseTypography.labelMd),
        ],
      ),
    );
  }

  Widget _miniChip(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: _miniBox(label, active, onTap),
    );
  }

  Widget _miniBox(String label, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HairWiseRadii.md),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? HairWiseColors.primaryContainer : HairWiseColors.surface,
          borderRadius: BorderRadius.circular(HairWiseRadii.md),
          border: Border.all(
            color: active ? HairWiseColors.primary : HairWiseColors.outlineVariant,
            width: active ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: HairWiseTypography.labelSm.copyWith(
            color: active
                ? HairWiseColors.onPrimaryContainer
                : HairWiseColors.onSurface,
          ),
        ),
      ),
    );
  }
}
