import 'package:flutter/material.dart';

import '../utils/app_extensions.dart';
import '../utils/app_motion.dart';

/// Pulls its [child] a few pixels toward the pointer while hovered and lets it
/// settle back on exit. Pointer-only: touch devices never trigger it.
class Magnetic extends StatefulWidget {
  const Magnetic({
    super.key,
    required this.child,
    this.strength = 0.28,
    this.maxOffset = 12,
  });

  final Widget child;

  /// Fraction of the pointer's distance from the center that the child moves.
  final double strength;
  final double maxOffset;

  @override
  State<Magnetic> createState() => _MagneticState();
}

class _MagneticState extends State<Magnetic> {
  Offset _target = Offset.zero;

  void _onHover(PointerEvent event) {
    final size = context.size;
    if (size == null) return;
    final fromCenter = event.localPosition - size.center(Offset.zero);
    final pulled = fromCenter * widget.strength;
    final next = Offset(
      pulled.dx.clamp(-widget.maxOffset, widget.maxOffset),
      pulled.dy.clamp(-widget.maxOffset, widget.maxOffset),
    );
    if (next != _target) setState(() => _target = next);
  }

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return widget.child;
    final resting = _target == Offset.zero;
    return MouseRegion(
      onHover: _onHover,
      onExit: (_) => setState(() => _target = Offset.zero),
      child: TweenAnimationBuilder<Offset>(
        tween: Tween<Offset>(end: _target),
        duration: resting ? AppMotion.slow : AppMotion.fast,
        curve: AppMotion.out,
        child: widget.child,
        builder: (context, offset, child) =>
            Transform.translate(offset: offset, child: child),
      ),
    );
  }
}
