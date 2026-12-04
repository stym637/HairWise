import 'package:material_ui/material_ui.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';
import 'hair_questionnaire_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  final bool returnOnSave;

  const ProfileSetupScreen({super.key, this.returnOnSave = false});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  int _step = 1;
  bool _initialized = false;

  late final TextEditingController _nameController;
  late final TextEditingController _ageController;
  late final TextEditingController _locationController;
  late final TextEditingController _routineController;

  String _gender = 'Male';
  double _sleepHours = 7;
  String _stressLevel = 'Moderate';
  String _dietPattern = 'Balanced';
  String _waterIntake = '2–3 Litres';
  String _exercise = '2–3x / wk';

  String _hairType = 'Straight';
  String _texture = 'Fine / Thin';
  String _length = 'Medium';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final s = HairWiseScope.of(context);
      _nameController = TextEditingController(text: s.fullName);
      _ageController = TextEditingController(text: s.age.toString());
      _locationController = TextEditingController(text: s.location);
      _routineController = TextEditingController(text: s.currentRoutine);
      _gender = s.gender;
      _sleepHours = s.sleepHours;
      _stressLevel = s.stressLevel;
      _dietPattern = s.dietPattern;
      _waterIntake = s.waterIntake;
      _exercise = s.exerciseFrequency;
      _hairType = s.hairType;
      _texture = s.hairTexture;
      _length = s.hairLength;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _locationController.dispose();
    _routineController.dispose();
    super.dispose();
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
    final state = HairWiseScope.of(context);
    state.updateProfile(
      name: _nameController.text.trim().isEmpty
          ? 'Satyam'
          : _nameController.text.trim(),
      userAge: int.tryParse(_ageController.text.trim()) ?? 24,
      userGender: _gender,
      userLocation: _locationController.text.trim(),
      sleep: _sleepHours,
      stress: _stressLevel,
      diet: _dietPattern,
      water: _waterIntake,
      exercise: _exercise,
      type: _hairType,
      texture: _texture,
      length: _length,
      routine: _routineController.text.trim(),
    );

    if (widget.returnOnSave) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HairQuestionnaireScreen()),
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
                // Header + Progress
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleBackButton(onPressed: _prev),
                        Text(
                          'Step $_step of 3',
                          style: AppTypography.monoSm(color: AppColors.primary),
                        ),
                        const SizedBox(width: 40),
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

                // Step Body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.gutterLg,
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
                                    ? 'Save Profile'
                                    : 'Save & Start Questionnaire')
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Personal Details', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Help us personalise your HairWise profile.',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Full Name', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _nameController,
                style: AppTypography.bodyMd(),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Age', style: AppTypography.labelMd()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        TextField(
                          controller: _ageController,
                          keyboardType: TextInputType.number,
                          style: AppTypography.monoMd(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Gender (Optional)',
                            style: AppTypography.labelMd()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _gender,
                          isExpanded: true,
                          style: AppTypography.bodyMd(),
                          items: const ['Male', 'Female', 'Prefer not to say']
                              .map((g) =>
                                  DropdownMenuItem(value: g, child: Text(g)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _gender = v);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text('Location (Optional)', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _locationController,
                style: AppTypography.bodyMd(),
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
        Text('Lifestyle Habits', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Sleep, stress, and hydration strongly influence hair health.',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Average Sleep', style: AppTypography.labelMd()),
                  Text(
                    '${_sleepHours.round()} hrs / night',
                    style: AppTypography.monoSm(color: AppColors.primary),
                  ),
                ],
              ),
              Slider(
                value: _sleepHours,
                min: 4,
                max: 10,
                divisions: 6,
                activeColor: AppColors.primary,
                onChanged: (v) => setState(() => _sleepHours = v),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Text('Stress Level', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutterXs),
              _OptionRow(
                options: const ['Low', 'Moderate', 'High'],
                selected: _stressLevel,
                onSelect: (v) => setState(() => _stressLevel = v),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Diet Pattern', style: AppTypography.labelMd()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _dietPattern,
                          isExpanded: true,
                          style: AppTypography.bodySm(
                            color: AppColors.onSurface,
                          ),
                          items: const [
                            'Balanced',
                            'Vegetarian',
                            'Irregular meals',
                          ]
                              .map((d) =>
                                  DropdownMenuItem(value: d, child: Text(d)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _dietPattern = v);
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
                        Text('Water Intake', style: AppTypography.labelMd()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _waterIntake,
                          isExpanded: true,
                          style: AppTypography.bodySm(
                            color: AppColors.onSurface,
                          ),
                          items: const [
                            '2–3 Litres',
                            'Under 1.5L',
                            '3+ Litres',
                          ]
                              .map((w) =>
                                  DropdownMenuItem(value: w, child: Text(w)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _waterIntake = v);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text('Exercise Frequency', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutterXs),
              _OptionRow(
                options: const ['Rarely', '2–3x / wk', 'Daily'],
                selected: _exercise,
                onSelect: (v) => setState(() => _exercise = v),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    const hairTypes = ['Straight', 'Wavy', 'Curly', 'Coily'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your Hair Profile', style: AppTypography.headlineLgMobile()),
        const SizedBox(height: AppSpacing.gutter2xs),
        Text(
          'Tell us about your natural hair type and current routine.',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hair Type', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutterXs),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.gutterXs,
                crossAxisSpacing: AppSpacing.gutterXs,
                childAspectRatio: 2.8,
                children: hairTypes.map((type) {
                  final selected = type == _hairType;
                  return InkWell(
                    onTap: () => setState(() => _hairType = type),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterSm,
                      ),
                      alignment: Alignment.centerLeft,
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
                        type,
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
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Texture', style: AppTypography.labelMd()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _texture,
                          isExpanded: true,
                          style: AppTypography.bodySm(
                            color: AppColors.onSurface,
                          ),
                          items: const [
                            'Fine / Thin',
                            'Medium',
                            'Thick / Coarse',
                          ]
                              .map((t) =>
                                  DropdownMenuItem(value: t, child: Text(t)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _texture = v);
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
                        Text('Length', style: AppTypography.labelMd()),
                        const SizedBox(height: AppSpacing.gutter2xs),
                        DropdownButtonFormField<String>(
                          initialValue: _length,
                          isExpanded: true,
                          style: AppTypography.bodySm(
                            color: AppColors.onSurface,
                          ),
                          items: const ['Short', 'Medium', 'Long']
                              .map((l) =>
                                  DropdownMenuItem(value: l, child: Text(l)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _length = v);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text('Current Hair-Care Routine', style: AppTypography.labelMd()),
              const SizedBox(height: AppSpacing.gutter2xs),
              TextField(
                controller: _routineController,
                style: AppTypography.bodySm(color: AppColors.onSurface),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OptionRow extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelect;

  const _OptionRow({
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(options.length, (i) {
        final opt = options[i];
        final isSelected = opt == selected;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: i < options.length - 1 ? AppSpacing.gutterXs : 0,
            ),
            child: InkWell(
              onTap: () => onSelect(opt),
              borderRadius: BorderRadius.circular(AppRadii.md),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.gutterXs,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryContainer
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.outlineVariant,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Text(
                  opt,
                  style: AppTypography.labelSm(
                    color: isSelected
                        ? AppColors.onPrimaryContainer
                        : AppColors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
