import 'package:material_ui/material_ui.dart';
import '../state/hairwise_state.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_widgets.dart';

class ProfessionalConsultationScreen extends StatefulWidget {
  const ProfessionalConsultationScreen({super.key});

  @override
  State<ProfessionalConsultationScreen> createState() =>
      _ProfessionalConsultationScreenState();
}

class _ProfessionalConsultationScreenState
    extends State<ProfessionalConsultationScreen> {
  int _tabIndex = 0; // 0 = Experts, 1 = Bookings
  String _selectedExpert = 'Dr. Ananya Verma';
  String _selectedDate = '05 Dec';
  String _selectedTime = '05:00 PM';

  static const _dates = ['05 Dec', '06 Dec', '07 Dec'];
  static const _times = ['11:00 AM', '05:00 PM', '06:30 PM'];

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
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Consult Experts',
                        style: AppTypography.headlineLgMobile(),
                      ),
                      Text(
                        'Sample specialist profiles for prototype',
                        style: AppTypography.bodySm(),
                      ),
                    ],
                  ),
                ),
                SegmentedPillBar(
                  labels: const ['Experts', 'Bookings'],
                  selectedIndex: _tabIndex,
                  onChanged: (idx) => setState(() => _tabIndex = idx),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterMd),

            if (_tabIndex == 0) ...[
              for (final expert in state.experts) ...[
                _ExpertCard(
                  expert: expert,
                  onBook: () {
                    setState(() {
                      _selectedExpert = expert.name;
                      _tabIndex = 1;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.gutterMd),
              ],
            ] else ...[
              // Quick Slot Selection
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
                      'Quick Slot Selection • $_selectedExpert',
                      style: AppTypography.labelSm(color: AppColors.primary),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Row(
                      children: List.generate(_dates.length, (i) {
                        final date = _dates[i];
                        final selected = date == _selectedDate;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: i < _dates.length - 1
                                  ? AppSpacing.gutterXs
                                  : 0,
                            ),
                            child: InkWell(
                              onTap: () => setState(() => _selectedDate = date),
                              borderRadius: BorderRadius.circular(AppRadii.md),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.gutterXs,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? AppColors.primaryContainer
                                      : AppColors.surface,
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.md),
                                  border: Border.all(
                                    color: selected
                                        ? AppColors.primary
                                        : AppColors.outlineVariant,
                                    width: selected ? 2 : 1,
                                  ),
                                ),
                                child: Text(
                                  date,
                                  style: AppTypography.monoSm(
                                    color: selected
                                        ? AppColors.onPrimaryContainer
                                        : AppColors.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Row(
                      children: List.generate(_times.length, (i) {
                        final time = _times[i];
                        final selected = time == _selectedTime;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: i < _times.length - 1
                                  ? AppSpacing.gutterXs
                                  : 0,
                            ),
                            child: InkWell(
                              onTap: () => setState(() => _selectedTime = time),
                              borderRadius: BorderRadius.circular(AppRadii.md),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacing.gutterXs,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? AppColors.primaryContainer
                                      : AppColors.surface,
                                  borderRadius:
                                      BorderRadius.circular(AppRadii.md),
                                  border: Border.all(
                                    color: selected
                                        ? AppColors.primary
                                        : AppColors.outlineVariant,
                                    width: selected ? 2 : 1,
                                  ),
                                ),
                                child: Text(
                                  time,
                                  style: AppTypography.monoSm(
                                    color: selected
                                        ? AppColors.onPrimaryContainer
                                        : AppColors.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    ElevatedButton(
                      onPressed: () {
                        state.bookAppointment(
                          expertName: _selectedExpert,
                          dateLabel: _selectedDate,
                          timeLabel: _selectedTime,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Consultation confirmed with $_selectedExpert on $_selectedDate at $_selectedTime',
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 44),
                      ),
                      child: const Text('Confirm Booking'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),

              // Upcoming Appointments
              for (final booking in state.bookings) ...[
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Upcoming Appointment',
                            style: AppTypography.titleSm(),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.gutterXs,
                              vertical: AppSpacing.gutter2xs,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryContainer,
                              borderRadius:
                                  BorderRadius.circular(AppRadii.full),
                            ),
                            child: Text(
                              booking.status,
                              style: AppTypography.labelSm(
                                color: AppColors.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      Text(
                        '${booking.expertName} • ${booking.mode}',
                        style: AppTypography.bodySm(),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${booking.dateLabel} • ${booking.timeLabel}',
                        style: AppTypography.monoSm(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _ExpertCard extends StatelessWidget {
  final ExpertProfile expert;
  final VoidCallback onBook;

  const _ExpertCard({required this.expert, required this.onBook});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              HairWiseImage(
                imageUrl: expert.imageUrl,
                width: 56,
                height: 56,
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppRadii.full),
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
                        Text(expert.name, style: AppTypography.titleMd()),
                        Text(
                          expert.fee,
                          style: AppTypography.monoSm(color: AppColors.primary),
                        ),
                      ],
                    ),
                    Text(expert.credentials, style: AppTypography.bodySm()),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(expert.bio, style: AppTypography.bodySm()),
          const SizedBox(height: AppSpacing.gutterSm),
          Container(
            padding: const EdgeInsets.only(top: AppSpacing.gutterXs),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.outlineVariant),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Next slot: ${expert.nextSlot}',
                  style: AppTypography.labelSm(color: AppColors.primary),
                ),
                InkWell(
                  onTap: onBook,
                  borderRadius: BorderRadius.circular(AppRadii.full),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterMd,
                      vertical: AppSpacing.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: expert.isPrimaryCta
                          ? AppColors.primary
                          : AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(AppRadii.full),
                    ),
                    child: Text(
                      'Book Slot',
                      style: AppTypography.labelSm(
                        color: expert.isPrimaryCta
                            ? AppColors.onPrimary
                            : AppColors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
