import 'dart:io';
import 'package:material_ui/material_ui.dart';
import '../theme/hairwise_theme.dart';

/// Responsive mobile shell matching the HTML `max-w-[390px] mx-auto` centered layout on wider screens.
class MobileFrame extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;

  const MobileFrame({
    super.key,
    required this.child,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? AppColors.background,
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: child,
      ),
    );
  }
}

/// Custom-painted botanical leaf brand mark from `01._Splash.html` SVG.
class HairWiseLeafLogo extends StatelessWidget {
  final double size;

  const HairWiseLeafLogo({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _LeafPainter(),
    );
  }
}

class _LeafPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / 48;
    final scaleY = size.height / 48;
    canvas.save();
    canvas.scale(scaleX, scaleY);

    final leafPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    final leafPath = Path()
      ..moveTo(24, 8)
      ..cubicTo(16.5, 14, 14, 23, 18, 32)
      ..cubicTo(20.5, 37.5, 24, 40, 24, 40)
      ..cubicTo(24, 40, 27.5, 37.5, 30, 32)
      ..cubicTo(34, 23, 31.5, 14, 24, 8)
      ..close();

    canvas.drawPath(leafPath, leafPaint);

    final veinPaint = Paint()
      ..color = AppColors.primaryContainer
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.2;

    canvas.drawLine(const Offset(24, 14), const Offset(24, 37), veinPaint);

    final sideVeinPaint = Paint()
      ..color = AppColors.primaryContainer
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.0;

    final rightVein = Path()
      ..moveTo(24, 22)
      ..quadraticBezierTo(27.5, 18.8, 32, 17.5);
    canvas.drawPath(rightVein, sideVeinPaint);

    final leftVein = Path()
      ..moveTo(24, 27)
      ..quadraticBezierTo(20.5, 23.8, 16, 22.5);
    canvas.drawPath(leftVein, sideVeinPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Network or local image widget with smooth loading placeholder and error fallback.
class HairWiseImage extends StatelessWidget {
  final String imageUrl;
  final String? localFilePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const HairWiseImage({
    super.key,
    required this.imageUrl,
    this.localFilePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    Widget img;
    if (localFilePath != null && localFilePath!.isNotEmpty) {
      img = Image.file(
        File(localFilePath!),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _networkWidget(),
      );
    } else {
      img = _networkWidget();
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: img);
    }
    return img;
  }

  Widget _networkWidget() {
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          width: width,
          height: height,
          color: AppColors.surfaceContainer,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primary,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: AppColors.primaryContainer,
          alignment: Alignment.center,
          child: const Icon(
            Icons.spa_outlined,
            color: AppColors.primary,
            size: 28,
          ),
        );
      },
    );
  }
}

/// Circular 40-44dp back button matching the Stitch headers.
class CircleBackButton extends StatelessWidget {
  final VoidCallback onPressed;
  final double size;

  const CircleBackButton({
    super.key,
    required this.onPressed,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadii.full),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: const Icon(
          Icons.arrow_back,
          size: 20,
          color: AppColors.onSurface,
        ),
      ),
    );
  }
}

/// Pill-shaped segmented toggle bar used across screens 04, 05, 11, 14, and 15.
class SegmentedPillBar extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final bool expand;

  const SegmentedPillBar({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutter2xs),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadii.full),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        children: List.generate(labels.length, (i) {
          final selected = i == selectedIndex;
          final item = GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterSm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadii.full),
              ),
              alignment: Alignment.center,
              child: Text(
                labels[i],
                style: AppTypography.labelSm(
                  color: selected
                      ? AppColors.onPrimary
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ),
          );
          return expand ? Expanded(child: item) : item;
        }),
      ),
    );
  }
}

/// Persistent 5-tab bottom navigation bar matching the Stitch HTML design:
/// Top indicator bar + 48x28 primaryContainer pill around filled active icon.
class HairWiseBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const HairWiseBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
    ),
    (
      label: 'Progress',
      icon: Icons.show_chart,
      activeIcon: Icons.show_chart,
    ),
    (
      label: 'Products',
      icon: Icons.shopping_bag_outlined,
      activeIcon: Icons.shopping_bag,
    ),
    (
      label: 'Consult',
      icon: Icons.medical_services_outlined,
      activeIcon: Icons.medical_services,
    ),
    (
      label: 'Profile',
      icon: Icons.person_outline,
      activeIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(
          top: BorderSide(color: AppColors.outlineVariant),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkCharcoal.withAlpha(15),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterSm,
            vertical: AppSpacing.gutterXs,
          ),
          child: Row(
            children: List.generate(_items.length, (i) {
              final item = _items[i];
              final selected = i == currentIndex;
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(i),
                  borderRadius: BorderRadius.circular(AppRadii.md),
                  child: SizedBox(
                    height: 54,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: 24,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: 4),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(AppRadii.full),
                          ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          width: 48,
                          height: 28,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primaryContainer
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(AppRadii.full),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            selected ? item.activeIcon : item.icon,
                            size: 20,
                            color: selected
                                ? AppColors.primary
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.labelSm(
                            color: selected
                                ? AppColors.primary
                                : AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
