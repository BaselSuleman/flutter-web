import 'package:flutter/material.dart';

import '../utils/app_extensions.dart';
import '../utils/app_motion.dart';

/// Tilts its content in 3D toward the pointer.
///
/// [builder] receives the current tilt as an offset in the -1..1 range on each
/// axis, so layers inside can add their own parallax on top of the rotation.
class Tilt extends StatefulWidget {
  const Tilt({super.key, required this.builder, this.maxAngle = 0.11});

  final Widget Function(BuildContext context, Offset tilt) builder;

  /// Rotation at the edges, in radians.
  final double maxAngle;

  @override
  State<Tilt> createState() => _TiltState();
}

class _TiltState extends State<Tilt> {
  Offset _target = Offset.zero;

  void _onHover(PointerEvent event) {
    final size = context.size;
    if (size == null || size.isEmpty) return;
    setState(() {
      _target = Offset(
        (event.localPosition.dx / size.width * 2 - 1).clamp(-1.0, 1.0),
        (event.localPosition.dy / size.height * 2 - 1).clamp(-1.0, 1.0),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return widget.builder(context, Offset.zero);
    final resting = _target == Offset.zero;
    return MouseRegion(
      onHover: _onHover,
      onExit: (_) => setState(() => _target = Offset.zero),
      child: TweenAnimationBuilder<Offset>(
        tween: Tween<Offset>(end: _target),
        duration: resting ? AppMotion.reveal : AppMotion.base,
        curve: AppMotion.out,
        builder: (context, tilt, _) {
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0011)
              ..rotateX(-tilt.dy * widget.maxAngle)
              ..rotateY(tilt.dx * widget.maxAngle),
            child: widget.builder(context, tilt),
          );
        },
      ),
    );
  }
}
