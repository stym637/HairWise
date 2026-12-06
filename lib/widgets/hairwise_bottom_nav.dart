import 'package:material_ui/material_ui.dart';

import '../theme/hairwise_theme.dart';

class HairWiseBottomNav extends StatelessWidget {
  const HairWiseBottomNav({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;

  static const _items = [
    (label: 'Home', icon: Icons.home_outlined, activeIcon: Icons.home),
    (
      label: 'Progress',
      icon: Icons.insights_outlined,
      activeIcon: Icons.insights
    ),
    (
      label: 'Products',
      icon: Icons.shopping_bag_outlined,
      activeIcon: Icons.shopping_bag
    ),
    (
      label: 'Consult',
      icon: Icons.medical_services_outlined,
      activeIcon: Icons.medical_services
    ),
    (label: 'Profile', icon: Icons.person_outline, activeIcon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: HairWiseColors.surface,
        border: Border(top: BorderSide(color: HairWiseColors.outlineVariant)),
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HairWiseSpacing.gutterSm,
        vertical: HairWiseSpacing.gutterXs,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(_items.length, (i) {
            final item = _items[i];
            final active = i == currentIndex;
            return Expanded(
              child: InkWell(
                onTap: () => onSelect(i),
                borderRadius: BorderRadius.circular(HairWiseRadii.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: HairWiseDurations.stateChange,
                      width: 24,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: active
                            ? HairWiseColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(HairWiseRadii.full),
                      ),
                    ),
                    AnimatedContainer(
                      duration: HairWiseDurations.stateChange,
                      width: 48,
                      height: 28,
                      decoration: BoxDecoration(
                        color: active
                            ? HairWiseColors.primaryContainer
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(HairWiseRadii.full),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        active ? item.activeIcon : item.icon,
                        size: 20,
                        color: active
                            ? HairWiseColors.primary
                            : HairWiseColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      style: HairWiseTypography.labelSm.copyWith(
                        color: active
                            ? HairWiseColors.primary
                            : HairWiseColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
