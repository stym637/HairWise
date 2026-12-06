import 'package:material_ui/material_ui.dart';

import '../theme/hairwise_theme.dart';

/// Botanical leaf emblem matching the SVG in 01._Splash.html.
class HairWiseLeafMark extends StatelessWidget {
  const HairWiseLeafMark({super.key, this.size = 48});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _LeafMarkPainter(),
    );
  }
}

class _LeafMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 48.0;
    final sy = size.height / 48.0;

    final leafFill = Paint()
      ..color = HairWiseColors.primary
      ..style = PaintingStyle.fill;

    final leafPath = Path()
      ..moveTo(24 * sx, 8 * sy)
      ..cubicTo(16.5 * sx, 14 * sy, 14 * sx, 23 * sy, 18 * sx, 32 * sy)
      ..cubicTo(20.5 * sx, 37.5 * sy, 24 * sx, 40 * sy, 24 * sx, 40 * sy)
      ..cubicTo(24 * sx, 40 * sy, 27.5 * sx, 37.5 * sy, 30 * sx, 32 * sy)
      ..cubicTo(34 * sx, 23 * sy, 31.5 * sx, 14 * sy, 24 * sx, 8 * sy)
      ..close();
    canvas.drawPath(leafPath, leafFill);

    final veinPaint = Paint()
      ..color = HairWiseColors.primaryContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2 * sx
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(24 * sx, 14 * sy), Offset(24 * sx, 37 * sy), veinPaint);

    final rightVein = Path()
      ..moveTo(24 * sx, 22 * sy)
      ..quadraticBezierTo(27.5 * sx, 18.8 * sy, 32 * sx, 17.5 * sy);
    canvas.drawPath(rightVein, veinPaint..strokeWidth = 2.0 * sx);

    final leftVein = Path()
      ..moveTo(24 * sx, 27 * sy)
      ..quadraticBezierTo(20.5 * sx, 23.8 * sy, 16 * sx, 22.5 * sy);
    canvas.drawPath(leftVein, veinPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HairWiseNetworkImage extends StatelessWidget {
  const HairWiseNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.borderRadius = HairWiseRadii.md,
    this.fit = BoxFit.cover,
  });

  final String url;
  final double? width;
  final double? height;
  final double borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: HairWiseColors.surfaceContainer,
            alignment: Alignment.center,
            child: const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (_, __, ___) => Container(
          width: width,
          height: height,
          color: HairWiseColors.primaryContainer,
          alignment: Alignment.center,
          child: const Icon(
            Icons.spa_outlined,
            color: HairWiseColors.primary,
          ),
        ),
      ),
    );
  }
}

class HairWiseSegmentedPill extends StatelessWidget {
  const HairWiseSegmentedPill({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(HairWiseSpacing.gutter2xs),
      decoration: BoxDecoration(
        color: HairWiseColors.surfaceContainer,
        borderRadius: BorderRadius.circular(HairWiseRadii.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabs.length, (i) {
          final selected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: HairWiseDurations.stateChange,
              padding: const EdgeInsets.symmetric(
                horizontal: HairWiseSpacing.gutterSm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: selected ? HairWiseColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(HairWiseRadii.full),
              ),
              child: Text(
                tabs[i],
                style: HairWiseTypography.labelSm.copyWith(
                  color: selected
                      ? HairWiseColors.onPrimary
                      : HairWiseColors.onSurfaceVariant,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class HairWiseCircleBackButton extends StatelessWidget {
  const HairWiseCircleBackButton({
    super.key,
    required this.onPressed,
    this.size = 40,
  });

  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(HairWiseRadii.full),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: HairWiseColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: HairWiseColors.outlineVariant),
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.arrow_back,
          size: 20,
          color: HairWiseColors.onSurface,
        ),
      ),
    );
  }
}

class HairWiseScreenFrame extends StatelessWidget {
  const HairWiseScreenFrame({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HairWiseColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: child,
          ),
        ),
      ),
    );
  }
}
