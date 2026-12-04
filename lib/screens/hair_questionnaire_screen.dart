import 'package:material_ui/material_ui.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'main_shell_screen.dart';

class HairQuestionnaireScreen extends StatefulWidget {
  final bool returnOnSave;

  const HairQuestionnaireScreen({super.key, this.returnOnSave = false});

  @override
  State<HairQuestionnaireScreen> createState() =>
      _HairQuestionnaireScreenState();
}

class _HairQuestionnaireScreenState extends State<HairQuestionnaireScreen> {
  int _step = 1;
  bool _initialized = false;

  String _primaryConcern = 'Hair thinning';
  String _duration = '3–6 months';
  String _fallFrequency = 'Noticeable daily shedding (50–100 strands)';
  bool _scalpItching = false;
  String _dandruff = 'Mild';
  String _familyHistory = 'Yes';
  String _washFreq = '3x / week';
  String _priorVisit = 'No, first time';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final s = HairWiseScope.of(context);
      _primaryConcern = s.primaryConcern;
      _duration = s.concernDuration;
      _fallFrequency = s.hairFallFrequency;
      _scalpItching = s.scalpItching;
      _dandruff = s.dandruffLevel;
      _familyHistory = s.familyHistory;
      _washFreq = s.washFrequency;
      _priorVisit = s.priorSpecialistVisit;
      _initialized = true;
    }
  }

  void _prev() {
    if (_step > 1) {
      setState(() => _step--);
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  void _next() {
    if (_step < 3) {
      setState(() => _step++);
      return;
    }
    HairWiseScope.of(context).updateQuestionnaire(
      concern: _primaryConcern,
      duration: _duration,
      frequency: _fallFrequency,
      itching: _scalpItching,
      dandruff: _dandruff,
      family: _familyHistory,
      wash: _washFreq,
      specialist: _priorVisit,
    );
    if (widget.returnOnSave) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainShellScreen()),
        (route) => false,
      );
    }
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
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleBackButton(onPressed: _prev),
                        Text(
                          _step == 3 ? 'Review • 3/3' : 'Hair Test • $_step/3',
                          style: AppTypography.monoSm(color: AppColors.primary),
                        ),
                        TextButton(
                          onPressed: () => setState(() => _step = 3),
                          child: Text(
                            'Review',
                            style:
                                AppTypography.labelSm(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.full),
                      child: LinearProgressIndicator(
                        value: _step / 3,
                        minHeight: 8,
                        backgroundColor: AppColors.surfaceContainerHigh,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),

                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.gutterMd,
                    ),
                    child: _step == 1
                        ? _buildStep1()
                        : (_step == 2 ? _buildStep2() : _buildStep3()),
                  ),
                ),

                // Footer
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.gutterMd),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: OutlinedButton(
                          onPressed: _prev,
                          child: const Text('Back'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: _next,
                          child: Text(
                            _step == 3
                                ? (widget.returnOnSave
                                    ? 'Save Answers'
                                    : 'Submit & Go to Dashboard')
                                : 'Continue',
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
      ),
    );
  }

  Widget _buildStep1() {
    const concerns = [
      (label: 'Hair thinning', icon: Icons.spa_outlined),
      (label: 'Hair fall', icon: Icons.water_drop_outlined),
      (label: 'Receding hairline', icon: Icons.face_outlined),
      (label: 'Dandruff / Scalp', icon: Icons.grain_outlined),
    ];
    const durations = [
      '< 3 months',
      '3–6 months',
      '6–12 months',
      '1+ year',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What is your primary hair concern?',
          style: AppTypography.headlineLgMobile(),
        ),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Select the concern that matters most to you right now.',
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppSpacing.gutterXs,
          crossAxisSpacing: AppSpacing.gutterXs,
          childAspectRatio: 1.85,
          children: concerns.map((item) {
            final selected = item.label == _primaryConcern;
            return InkWell(
              onTap: () => setState(() => _primaryConcern = item.label),
              borderRadius: BorderRadius.circular(AppRadii.lg),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.gutterMd),
                decoration: BoxDecoration(
                  color:
                      selected ? AppColors.primaryContainer : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  border: Border.all(
                    color:
                        selected ? AppColors.primary : AppColors.outlineVariant,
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
                          ? AppColors.primary
                          : AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(height: AppSpacing.gutter2xs),
                    Text(
                      item.label,
                      style: AppTypography.titleSm(
                        color: selected
                            ? AppColors.onPrimaryContainer
                            : AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How long have you noticed this?',
                style: AppTypography.labelMd(),
              ),
              const SizedBox(height: AppSpacing.gutterXs),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.gutterXs,
                crossAxisSpacing: AppSpacing.gutterXs,
                childAspectRatio: 3.4,
                children: durations.map((dur) {
                  final selected = dur == _duration;
                  return InkWell(
                    onTap: () => setState(() => _duration = dur),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primaryContainer
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : AppColors.outlineVariant,
                          width: selected ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        dur,
                        style: AppTypography.labelSm(
                          color: selected
                              ? AppColors.onPrimaryContainer
                              : AppColors.onSurface,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Scalp & Hair History',
          style: AppTypography.headlineLgMobile(),
        ),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Quick details on shedding, scalp comfort, and family history.',
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hair fall frequency', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              DropdownButtonFormField<String>(
                initialValue: _fallFrequency,
                isExpanded: true,
                style: AppTypography.bodySm(color: AppColors.onSurface),
                items: const [
                  'Noticeable daily shedding (50–100 strands)',
                  'Mild seasonal shedding',
                  'Heavy shedding during washing',
                ]
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _fallFrequency = v);
                },
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Scalp itching?', style: AppTypography.labelSm()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        Row(
                          children: [
                            Expanded(
                              child: _SmallChoiceChip(
                                label: 'Yes',
                                selected: _scalpItching,
                                onTap: () =>
                                    setState(() => _scalpItching = true),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutter2xs),
                            Expanded(
                              child: _SmallChoiceChip(
                                label: 'No',
                                selected: !_scalpItching,
                                onTap: () =>
                                    setState(() => _scalpItching = false),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dandruff / Dryness?',
                          style: AppTypography.labelSm(),
                        ),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        Row(
                          children: [
                            Expanded(
                              child: _SmallChoiceChip(
                                label: 'Mild',
                                selected: _dandruff == 'Mild',
                                onTap: () => setState(() => _dandruff = 'Mild'),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutter2xs),
                            Expanded(
                              child: _SmallChoiceChip(
                                label: 'None',
                                selected: _dandruff == 'None',
                                onTap: () => setState(() => _dandruff = 'None'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text(
                'Does hair loss run in your family?',
                style: AppTypography.labelMd(),
              ),
              const SizedBox(height: AppSpacing.gutter2xs),
              Row(
                children: ['Yes', 'No', 'Not sure'].map((opt) {
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: opt != 'Not sure' ? AppSpacing.gutterXs : 0,
                      ),
                      child: _SmallChoiceChip(
                        label: opt,
                        selected: _familyHistory == opt,
                        onTap: () => setState(() => _familyHistory = opt),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Wash frequency', style: AppTypography.labelSm()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _washFreq,
                          isExpanded: true,
                          style: AppTypography.bodySm(
                            color: AppColors.onSurface,
                          ),
                          items: const [
                            '3x / week',
                            'Daily',
                            '1–2x / week',
                          ]
                              .map((w) =>
                                  DropdownMenuItem(value: w, child: Text(w)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _washFreq = v);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Prior specialist visit?',
                          style: AppTypography.labelSm(),
                        ),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _priorVisit,
                          isExpanded: true,
                          style: AppTypography.bodySm(
                            color: AppColors.onSurface,
                          ),
                          items: const [
                            'No, first time',
                            'Yes, previously',
                          ]
                              .map((p) =>
                                  DropdownMenuItem(value: p, child: Text(p)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _priorVisit = v);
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
      ],
    );
  }

  Widget _buildStep3() {
    final scalpDesc =
        '${_dandruff == 'Mild' ? 'Mild dryness' : 'No dryness'}, ${_scalpItching ? 'with itching' : 'no itching'}';
    final rows = [
      ('Primary Concern', _primaryConcern),
      ('Duration', _duration),
      ('Scalp Condition', scalpDesc),
      ('Family History', _familyHistory),
      ('Wash Frequency', _washFreq),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Review Your Answers', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Confirm your details before generating your personalised dashboard.',
          style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.gutterMd),
        Container(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            children: List.generate(rows.length, (i) {
              final item = rows[i];
              return Container(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.gutterXs,
                ),
                decoration: i < rows.length - 1
                    ? const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: AppColors.outlineVariant),
                        ),
                      )
                    : null,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.$1, style: AppTypography.bodySm()),
                    Text(item.$2, style: AppTypography.labelMd()),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _SmallChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SmallChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterXs),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryContainer : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.labelSm(
            color:
                selected ? AppColors.onPrimaryContainer : AppColors.onSurface,
          ),
        ),
      ),
    );
  }
}
