import 'package:material_ui/material_ui.dart';

import '../routes/hairwise_routes.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  int _step = 1; // 1..3

  late TextEditingController _nameCtrl;
  late TextEditingController _ageCtrl;
  late TextEditingController _locationCtrl;
  late TextEditingController _routineCtrl;

  String _gender = 'Male';
  int _sleepHours = 7;
  String _stressLevel = 'Moderate';
  String _dietPattern = 'Balanced';
  String _waterIntake = '2-3 Litres';
  String _exerciseFrequency = '2-3x / wk';
  String _hairType = 'Straight';
  String _texture = 'Fine / Thin';
  String _length = 'Short';

  bool _initialized = false;

  static const _genderOptions = ['Male', 'Female', 'Prefer not to say'];
  static const _stressOptions = ['Low', 'Moderate', 'High'];
  static const _dietOptions = ['Balanced', 'Vegetarian', 'Irregular meals'];
  static const _waterOptions = ['2-3 Litres', 'Under 1.5L', '3+ Litres'];
  static const _exerciseOptions = ['Rarely', '2-3x / wk', 'Daily'];
  static const _hairTypeOptions = ['Straight', 'Wavy', 'Curly', 'Coily'];
  static const _textureOptions = ['Fine / Thin', 'Medium', 'Thick / Coarse'];
  static const _lengthOptions = ['Short', 'Medium', 'Long'];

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
      final p = HairWiseScope.of(context).profile;
      _nameCtrl = TextEditingController(text: p.fullName);
      _ageCtrl = TextEditingController(text: p.age.toString());
      _locationCtrl = TextEditingController(text: p.location);
      _routineCtrl = TextEditingController(text: p.currentRoutine);
      _gender = _matchOption(p.gender, _genderOptions);
      _sleepHours = p.sleepHours.clamp(4, 10);
      _stressLevel = _matchOption(p.stressLevel, _stressOptions);
      _dietPattern = _matchOption(p.dietPattern, _dietOptions);
      _waterIntake = _matchOption(p.waterIntake, _waterOptions);
      _exerciseFrequency = _matchOption(p.exerciseFrequency, _exerciseOptions);
      _hairType = _matchOption(p.hairType, _hairTypeOptions);
      _texture = _matchOption(p.texture, _textureOptions);
      _length = _matchOption(p.length, _lengthOptions);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _locationCtrl.dispose();
    _routineCtrl.dispose();
    super.dispose();
  }

  Future<void> _onNext() async {
    if (_step < 3) {
      setState(() => _step += 1);
      return;
    }
    final state = HairWiseScope.of(context);
    final updated = state.profile.copyWith(
      fullName: _nameCtrl.text.trim().isEmpty ? 'Satyam' : _nameCtrl.text.trim(),
      age: int.tryParse(_ageCtrl.text) ?? 24,
      gender: _gender,
      location: _locationCtrl.text.trim(),
      sleepHours: _sleepHours,
      stressLevel: _stressLevel,
      dietPattern: _dietPattern,
      waterIntake: _waterIntake,
      exerciseFrequency: _exerciseFrequency,
      hairType: _hairType,
      texture: _texture,
      length: _length,
      currentRoutine: _routineCtrl.text.trim(),
    );
    await state.saveProfile(updated);
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(HairWiseRoutes.hairQuestionnaire);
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
                  'Step $_step of 3',
                  style: HairWiseTypography.monoSm.copyWith(
                    color: HairWiseColors.primary,
                  ),
                ),
                const SizedBox(width: 40),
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
                  vertical: HairWiseSpacing.gutterLg,
                ),
                child: _step == 1
                    ? _buildStep1()
                    : _step == 2
                        ? _buildStep2()
                        : _buildStep3(),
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
                        _step == 3 ? 'Save & Start Questionnaire' : 'Continue',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Personal Details', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: 4),
        Text(
          'Help us personalise your HairWise profile.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Full Name', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutter2xs),
                TextField(controller: _nameCtrl),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Age', style: HairWiseTypography.labelMd),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          TextField(
                            controller: _ageCtrl,
                            keyboardType: TextInputType.number,
                            style: HairWiseTypography.monoMd,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HairWiseSpacing.gutterSm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Gender (Optional)', style: HairWiseTypography.labelMd),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          DropdownButtonFormField<String>(
                            initialValue: _gender,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'Male', child: Text('Male')),
                              DropdownMenuItem(value: 'Female', child: Text('Female')),
                              DropdownMenuItem(
                                value: 'Prefer not to say',
                                child: Text('Prefer not to say'),
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _gender = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Text('Location (Optional)', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutter2xs),
                TextField(controller: _locationCtrl),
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
        Text('Lifestyle Habits', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: 4),
        Text(
          'Sleep, stress, and hydration strongly influence hair health.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Average Sleep', style: HairWiseTypography.labelMd),
                    Text(
                      '$_sleepHours hrs / night',
                      style: HairWiseTypography.monoSm.copyWith(
                        color: HairWiseColors.primary,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _sleepHours.toDouble(),
                  min: 4,
                  max: 10,
                  divisions: 6,
                  activeColor: HairWiseColors.primary,
                  onChanged: (v) => setState(() => _sleepHours = v.round()),
                ),
                const SizedBox(height: HairWiseSpacing.gutterSm),
                Text('Stress Level', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                _choiceRow(
                  options: const ['Low', 'Moderate', 'High'],
                  selected: _stressLevel,
                  onSelect: (v) => setState(() => _stressLevel = v),
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Diet Pattern', style: HairWiseTypography.labelMd),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          DropdownButtonFormField<String>(
                            initialValue: _dietPattern,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'Balanced', child: Text('Balanced')),
                              DropdownMenuItem(
                                  value: 'Vegetarian', child: Text('Vegetarian')),
                              DropdownMenuItem(
                                  value: 'Irregular meals',
                                  child: Text('Irregular meals')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _dietPattern = v);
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
                          Text('Water Intake', style: HairWiseTypography.labelMd),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          DropdownButtonFormField<String>(
                            initialValue: _waterIntake,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                  value: '2-3 Litres', child: Text('2-3 Litres')),
                              DropdownMenuItem(
                                  value: 'Under 1.5L', child: Text('Under 1.5L')),
                              DropdownMenuItem(
                                  value: '3+ Litres', child: Text('3+ Litres')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _waterIntake = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Text('Exercise Frequency', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                _choiceRow(
                  options: const ['Rarely', '2-3x / wk', 'Daily'],
                  selected: _exerciseFrequency,
                  onSelect: (v) => setState(() => _exerciseFrequency = v),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your Hair Profile', style: HairWiseTypography.headlineLgMobile),
        const SizedBox(height: 4),
        Text(
          'Tell us about your natural hair type and current routine.',
          style: HairWiseTypography.bodyMd,
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hair Type', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: HairWiseSpacing.gutterXs,
                  crossAxisSpacing: HairWiseSpacing.gutterXs,
                  childAspectRatio: 2.8,
                  children: ['Straight', 'Wavy', 'Curly', 'Coily'].map((type) {
                    final selected = _hairType == type;
                    return InkWell(
                      onTap: () => setState(() => _hairType = type),
                      borderRadius: BorderRadius.circular(HairWiseRadii.md),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: HairWiseSpacing.gutterSm,
                        ),
                        alignment: Alignment.centerLeft,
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
                          type,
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
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Texture', style: HairWiseTypography.labelMd),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          DropdownButtonFormField<String>(
                            initialValue: _texture,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                  value: 'Fine / Thin', child: Text('Fine / Thin')),
                              DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                              DropdownMenuItem(
                                  value: 'Thick / Coarse',
                                  child: Text('Thick / Coarse')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _texture = v);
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
                          Text('Length', style: HairWiseTypography.labelMd),
                          const SizedBox(height: HairWiseSpacing.gutter2xs),
                          DropdownButtonFormField<String>(
                            initialValue: _length,
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'Short', child: Text('Short')),
                              DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                              DropdownMenuItem(value: 'Long', child: Text('Long')),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _length = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HairWiseSpacing.gutterMd),
                Text('Current Hair-Care Routine', style: HairWiseTypography.labelMd),
                const SizedBox(height: HairWiseSpacing.gutter2xs),
                TextField(
                  controller: _routineCtrl,
                  style: HairWiseTypography.bodySm.copyWith(
                    color: HairWiseColors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _choiceRow({
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelect,
  }) {
    return Row(
      children: options.map((opt) {
        final active = opt == selected;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: opt == options.last ? 0 : HairWiseSpacing.gutterXs,
            ),
            child: InkWell(
              onTap: () => onSelect(opt),
              borderRadius: BorderRadius.circular(HairWiseRadii.md),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active
                      ? HairWiseColors.primaryContainer
                      : HairWiseColors.surface,
                  borderRadius: BorderRadius.circular(HairWiseRadii.md),
                  border: Border.all(
                    color: active
                        ? HairWiseColors.primary
                        : HairWiseColors.outlineVariant,
                    width: active ? 2 : 1,
                  ),
                ),
                child: Text(
                  opt,
                  style: HairWiseTypography.labelSm.copyWith(
                    color: active
                        ? HairWiseColors.onPrimaryContainer
                        : HairWiseColors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
