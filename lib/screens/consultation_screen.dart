import 'package:material_ui/material_ui.dart';

import '../models/hairwise_models.dart';
import '../state/app_state.dart';
import '../state/hairwise_scope.dart';
import '../theme/hairwise_theme.dart';
import '../widgets/hairwise_components.dart';

class ConsultationScreen extends StatefulWidget {
  const ConsultationScreen({super.key});

  @override
  State<ConsultationScreen> createState() => _ConsultationScreenState();
}

class _ConsultationScreenState extends State<ConsultationScreen> {
  int _tab = 0; // 0 = Experts, 1 = Bookings
  int _selectedDoctorId = 1;
  String _selectedDate = '05 Dec';
  String _selectedTime = '05:00 PM';

  @override
  Widget build(BuildContext context) {
    final state = HairWiseScope.of(context);
    final selectedDoctor = state.specialists.firstWhere(
      (d) => d.id == _selectedDoctorId,
      orElse: () => state.specialists.first,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterLg,
        HairWiseSpacing.pageMargin,
        HairWiseSpacing.gutterXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Consult Experts',
                        style: HairWiseTypography.headlineLgMobile),
                    Text(
                      'Sample specialist profiles for prototype',
                      style: HairWiseTypography.bodySm,
                    ),
                  ],
                ),
              ),
              HairWiseSegmentedPill(
                tabs: const ['Experts', 'Bookings'],
                selectedIndex: _tab,
                onChanged: (i) => setState(() => _tab = i),
              ),
            ],
          ),
          const SizedBox(height: HairWiseSpacing.gutterMd),
          if (_tab == 0)
            _buildBrowseView(state.specialists)
          else
            _buildBookingsView(state, selectedDoctor),
        ],
      ),
    );
  }

  Widget _buildBrowseView(List<SpecialistDoctor> doctors) {
    return Column(
      children: doctors.asMap().entries.map((entry) {
        final idx = entry.key;
        final doc = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterMd),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      HairWiseNetworkImage(
                        url: doc.avatarUrl,
                        width: 56,
                        height: 56,
                        borderRadius: HairWiseRadii.full,
                      ),
                      const SizedBox(width: HairWiseSpacing.gutterSm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(doc.name, style: HairWiseTypography.titleMd),
                                Text(
                                  '₹${doc.feeInr}',
                                  style: HairWiseTypography.monoSm.copyWith(
                                    color: HairWiseColors.primary,
                                  ),
                                ),
                              ],
                            ),
                            Text(doc.credentials, style: HairWiseTypography.bodySm),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Text(doc.bio, style: HairWiseTypography.bodySm),
                  const SizedBox(height: HairWiseSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.only(top: HairWiseSpacing.gutterXs),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: HairWiseColors.outlineVariant),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          doc.nextSlotLabel,
                          style: HairWiseTypography.labelSm.copyWith(
                            color: HairWiseColors.primary,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedDoctorId = doc.id;
                              _tab = 1;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: idx == 0
                                ? HairWiseColors.primary
                                : HairWiseColors.primaryContainer,
                            foregroundColor: idx == 0
                                ? HairWiseColors.onPrimary
                                : HairWiseColors.onPrimaryContainer,
                            elevation: 0,
                            minimumSize: const Size(0, 36),
                            padding: const EdgeInsets.symmetric(
                              horizontal: HairWiseSpacing.gutterMd,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(HairWiseRadii.full),
                            ),
                          ),
                          child: const Text('Book Slot'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBookingsView(HairWiseAppState state, SpecialistDoctor doc) {
    return Column(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Slot Selection • ${doc.name}',
                  style: HairWiseTypography.labelSm.copyWith(
                    color: HairWiseColors.primary,
                  ),
                ),
                const SizedBox(height: HairWiseSpacing.gutterSm),
                Row(
                  children: ['05 Dec', '06 Dec', '07 Dec'].map((date) {
                    final active = _selectedDate == date;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: date == '07 Dec' ? 0 : HairWiseSpacing.gutterXs,
                        ),
                        child: _slotChip(
                          date,
                          active,
                          () => setState(() => _selectedDate = date),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: HairWiseSpacing.gutterXs),
                Row(
                  children: ['11:00 AM', '05:00 PM', '06:30 PM'].map((time) {
                    final active = _selectedTime == time;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: time == '06:30 PM'
                              ? 0
                              : HairWiseSpacing.gutterXs,
                        ),
                        child: _slotChip(
                          time,
                          active,
                          () => setState(() => _selectedTime = time),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: HairWiseSpacing.gutterSm),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () async {
                      await state.bookSlot(
                        specialist: doc,
                        slotDate: _selectedDate,
                        slotTime: _selectedTime,
                      );
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Booked ${doc.name} on $_selectedDate at $_selectedTime.',
                          ),
                        ),
                      );
                    },
                    child: const Text('Confirm Booking'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: HairWiseSpacing.gutterMd),
        ...state.bookings.map(
          (b) => Padding(
            padding: const EdgeInsets.only(bottom: HairWiseSpacing.gutterSm),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(HairWiseSpacing.gutterMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Upcoming Appointment',
                            style: HairWiseTypography.titleSm),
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
                            b.status,
                            style: HairWiseTypography.labelSm.copyWith(
                              color: HairWiseColors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${b.specialistName} • ${b.mode}',
                      style: HairWiseTypography.bodySm,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${b.slotDate} • ${b.slotTime}',
                      style: HairWiseTypography.monoSm.copyWith(
                        color: HairWiseColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _slotChip(String label, bool active, VoidCallback onTap) {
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
          style: HairWiseTypography.monoSm.copyWith(
            color: active
                ? HairWiseColors.onPrimaryContainer
                : HairWiseColors.onSurface,
          ),
        ),
      ),
    );
  }
}
