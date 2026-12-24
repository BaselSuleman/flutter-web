import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_motion.dart';

/// A flat panel whose border and surface light up around the pointer, like a
/// torch moving across it. Used for grid tiles so a whole group of cards
/// reacts as one surface instead of each card just "lifting".
class SpotlightCard extends StatefulWidget {
  const SpotlightCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(28),
    this.radius = 20,
    this.color = AppColors.surface,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color color;

  @override
  State<SpotlightCard> createState() => _SpotlightCardState();
}

class _SpotlightCardState extends State<SpotlightCard>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<Offset> _pointer = ValueNotifier<Offset>(Offset.zero);
  late final AnimationController _intensity = AnimationController(
    vsync: this,
    duration: AppMotion.base,
  );

  @override
  void dispose() {
    _pointer.dispose();
    _intensity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _intensity.forward(),
      onExit: (_) => _intensity.reverse(),
      onHover: (event) => _pointer.value = event.localPosition,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _SpotlightPainter(
            pointer: _pointer,
            intensity: _intensity,
            radius: widget.radius,
            color: widget.color,
          ),
          child: Padding(padding: widget.padding, child: widget.child),
        ),
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter({
    required this.pointer,
    required this.intensity,
    required this.radius,
    required this.color,
  }) : super(repaint: Listenable.merge([pointer, intensity]));

  final ValueListenable<Offset> pointer;
  final Animation<double> intensity;
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final border = rrect.deflate(0.5);
    canvas.drawRRect(rrect, Paint()..color = color);
    canvas.drawRRect(
      border,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = AppColors.border,
    );

    final k = intensity.value;
    if (k == 0) return;
    final p = pointer.value;
    final reach = size.longestSide * 0.75;
    final light = Rect.fromCircle(center: p, radius: reach);

    canvas.save();
    canvas.clipRRect(rrect);
    canvas.drawRect(
      light,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.primaryColor.withValues(alpha: 0.13 * k),
            AppColors.primaryColor.withValues(alpha: 0),
          ],
        ).createShader(light),
    );
    canvas.restore();

    canvas.drawRRect(
      border,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..shader = RadialGradient(
          colors: [
            AppColors.primaryLightAccent.withValues(alpha: 0.95 * k),
            AppColors.primaryLightAccent.withValues(alpha: 0),
          ],
          stops: const [0, 0.7],
        ).createShader(light),
    );
  }

  @override
  bool shouldRepaint(_SpotlightPainter oldDelegate) =>
      oldDelegate.radius != radius || oldDelegate.color != color;
}
