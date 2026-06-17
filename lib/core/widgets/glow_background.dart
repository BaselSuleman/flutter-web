import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

/// Soft, slowly drifting radial "glow" blobs used behind hero / section
/// content. Pure transform/opacity animation (cheap), and goes static when
/// reduce-motion is requested.
class AnimatedGlowBackground extends StatefulWidget {
  const AnimatedGlowBackground({super.key, this.intensity = 1});

  /// Multiplies blob opacity (0..1) for subtler sections.
  final double intensity;

  @override
  State<AnimatedGlowBackground> createState() => _AnimatedGlowBackgroundState();
}

class _AnimatedGlowBackgroundState extends State<AnimatedGlowBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 18),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (!reduce && !_ac.isAnimating) {
      _ac.repeat();
    }
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _ac,
        builder: (context, _) {
          final t = _ac.value * 2 * math.pi;
          return Stack(
            children: [
              _blob(
                color: AppColors.primaryColor,
                size: 520,
                opacity: 0.22 * widget.intensity,
                dx: -120 + math.sin(t) * 40,
                dy: -140 + math.cos(t) * 30,
              ),
              _blob(
                color: AppColors.secondaryColor,
                size: 460,
                opacity: 0.18 * widget.intensity,
                dx: math.cos(t * 0.8) * 50,
                dy: 120 + math.sin(t * 0.8) * 40,
                alignRight: true,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _blob({
    required Color color,
    required double size,
    required double opacity,
    required double dx,
    required double dy,
    bool alignRight = false,
  }) {
    return Positioned(
      left: alignRight ? null : dx,
      right: alignRight ? -dx : null,
      top: dy,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withOpacity(opacity),
              color.withOpacity(0),
            ],
          ),
        ),
      ),
    );
  }
}
