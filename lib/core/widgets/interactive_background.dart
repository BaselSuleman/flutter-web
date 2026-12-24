import 'dart:math' as math;
import 'dart:ui' show PointMode;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_extensions.dart';
import 'scroll_reveal.dart';

/// Hero backdrop: a dot grid, two slowly drifting aurora glows and a soft
/// spotlight that follows the pointer and lights up the dots around it.
///
/// Everything is painted in a single [CustomPainter] driven by listenables, so
/// no widgets rebuild while it animates. The ticker pauses once the hero has
/// scrolled out of view, and reduced-motion users get a static composition.
class InteractiveBackground extends StatefulWidget {
  const InteractiveBackground({super.key, required this.pointer});

  /// Pointer position in this widget's coordinates, or null when the pointer
  /// is outside (and always on touch devices).
  final ValueListenable<Offset?> pointer;

  @override
  State<InteractiveBackground> createState() => _InteractiveBackgroundState();
}

class _InteractiveBackgroundState extends State<InteractiveBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _time = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 26),
  )..addListener(_easePointer);

  /// Pointer position smoothed toward the real one each frame.
  final ValueNotifier<Offset?> _eased = ValueNotifier<Offset?>(null);

  ScrollController? _scroll;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    widget.pointer.addListener(_onPointer);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = context.reduceMotion;
    final next = ScrollControllerProvider.of(context);
    if (next != _scroll) {
      _scroll?.removeListener(_syncTicker);
      _scroll = next;
      _scroll?.addListener(_syncTicker);
    }
    _syncTicker();
  }

  /// Run the ticker only while the hero is on screen.
  void _syncTicker() {
    final size = context.size;
    final scroll = _scroll;
    final offscreen = size != null &&
        scroll != null &&
        scroll.hasClients &&
        scroll.offset > size.height;
    final shouldRun = !_reduceMotion && !offscreen;
    if (shouldRun && !_time.isAnimating) {
      _time.repeat();
    } else if (!shouldRun && _time.isAnimating) {
      _time.stop();
    }
  }

  void _onPointer() {
    // Without a running ticker there is nothing to ease the value.
    if (!_time.isAnimating) _eased.value = widget.pointer.value;
  }

  void _easePointer() {
    final target = widget.pointer.value;
    final current = _eased.value;
    if (target == null || current == null) {
      _eased.value = target;
    } else {
      _eased.value = Offset.lerp(current, target, 0.14);
    }
  }

  @override
  void dispose() {
    widget.pointer.removeListener(_onPointer);
    _scroll?.removeListener(_syncTicker);
    _time.dispose();
    _eased.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _BackdropPainter(time: _time, pointer: _eased),
        ),
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  _BackdropPainter({required this.time, required this.pointer})
      : super(repaint: Listenable.merge([time, pointer]));

  final Animation<double> time;
  final ValueListenable<Offset?> pointer;

  static const double _spacing = 36;
  static const double _lightRadius = 190;

  // The grid only depends on the canvas size, so it is built once per size.
  static Size? _gridSize;
  static List<Offset> _grid = const [];

  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value * 2 * math.pi;
    final short = size.shortestSide;

    _glow(
      canvas,
      Offset(size.width * 0.78 + math.cos(t) * 46,
          size.height * 0.28 + math.sin(t) * 34),
      short * 0.62,
      AppColors.primaryColor.withValues(alpha: 0.20),
    );
    _glow(
      canvas,
      Offset(size.width * 0.10 + math.sin(t) * 52,
          size.height * 0.86 + math.cos(t) * 30),
      short * 0.5,
      AppColors.secondaryColor.withValues(alpha: 0.14),
    );

    if (_gridSize != size) {
      _gridSize = size;
      _grid = [
        for (double y = _spacing / 2; y < size.height; y += _spacing)
          for (double x = _spacing / 2; x < size.width; x += _spacing)
            Offset(x, y),
      ];
    }
    canvas.drawPoints(
      PointMode.points,
      _grid,
      Paint()
        ..color = AppColors.white.withValues(alpha: 0.085)
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );

    final p = pointer.value;
    if (p != null) {
      _glow(canvas, p, 300, AppColors.primaryLightAccent.withValues(alpha: 0.11));
      _lightDots(canvas, size, p);
    }

    // Melt the backdrop into the page below.
    final fade = Rect.fromLTWH(0, size.height * 0.72, size.width, size.height * 0.28);
    canvas.drawRect(
      fade,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x0007070B), AppColors.scaffoldColor],
        ).createShader(fade),
    );
  }

  void _glow(Canvas canvas, Offset center, double radius, Color color) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
        ).createShader(rect),
    );
  }

  /// Brightens only the handful of grid dots near the pointer.
  void _lightDots(Canvas canvas, Size size, Offset p) {
    final paint = Paint()..strokeCap = StrokeCap.round;
    final startX =
        (((p.dx - _lightRadius) / _spacing).floor() * _spacing) + _spacing / 2;
    final startY =
        (((p.dy - _lightRadius) / _spacing).floor() * _spacing) + _spacing / 2;
    for (double y = startY; y <= p.dy + _lightRadius; y += _spacing) {
      if (y < 0 || y > size.height) continue;
      for (double x = startX; x <= p.dx + _lightRadius; x += _spacing) {
        if (x < 0 || x > size.width) continue;
        final d = (Offset(x, y) - p).distance;
        if (d > _lightRadius) continue;
        final k = 1 - d / _lightRadius;
        paint
          ..color = Color.lerp(
            AppColors.primaryLightAccent,
            AppColors.white,
            k,
          )!
              .withValues(alpha: 0.75 * k)
          ..strokeWidth = 1.5 + 2.2 * k;
        canvas.drawPoints(PointMode.points, [Offset(x, y)], paint);
      }
    }
  }

  @override
  bool shouldRepaint(_BackdropPainter oldDelegate) =>
      oldDelegate.time != time || oldDelegate.pointer != pointer;
}
