import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/widgets/scroll_linked.dart';
import '../../../../data/models/project.dart';
import 'project_image.dart';

/// A project's screenshots as a fan of three screens on a lit stage.
///
/// The side screens sit behind and tilted away from the center one. On hover
/// the fan opens and the center screen lifts; while scrolling, the layers
/// drift at different speeds for depth. Fills whatever box it is given.
class ProjectShowcase extends StatefulWidget {
  const ProjectShowcase({
    super.key,
    required this.project,
    this.radius = 28,
    this.framed = true,
  });

  final Project project;
  final double radius;

  /// Whether to draw the stage's own border (off when a parent card does).
  final bool framed;

  @override
  State<ProjectShowcase> createState() => _ProjectShowcaseState();
}

class _ProjectShowcaseState extends State<ProjectShowcase> {
  /// Screenshot aspect ratio (width / height) of a phone screen.
  static const double _screenAspect = 0.462;

  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final images = widget.project.imageUrl;
    final bool reduceMotion = context.reduceMotion;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: RepaintBoundary(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.radius),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(widget.radius),
              border:
                  widget.framed ? Border.all(color: AppColors.border) : null,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final double w = constraints.maxWidth;
                final double h = constraints.maxHeight;
                // Size the screens by height, then shrink if three abreast
                // would not fit the width.
                double screenH = h * 0.8;
                double screenW = screenH * _screenAspect;
                if (screenW * 2.7 > w) {
                  screenW = w / 2.7;
                  screenH = screenW / _screenAspect;
                }

                return TweenAnimationBuilder<double>(
                  tween: Tween<double>(end: _hovered ? 1 : 0),
                  duration: AppMotion.slow,
                  curve: AppMotion.out,
                  builder: (context, hover, _) {
                    return ScrollLinked(
                      builder: (context, geometry, _) {
                        // -1 … 1 across the pass through the viewport.
                        final double drift =
                            reduceMotion ? 0 : (geometry.passage - 0.5) * 2;
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            // Stage light.
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: RadialGradient(
                                    center: const Alignment(0, 0.9),
                                    radius: 0.95,
                                    colors: [
                                      AppColors.primaryColor.withValues(
                                        alpha: 0.20 + 0.12 * hover,
                                      ),
                                      AppColors.primaryColor
                                          .withValues(alpha: 0),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (images.length > 1)
                              _screen(
                                images[1],
                                label: 2,
                                width: screenW,
                                height: screenH,
                                dx: -screenW * (0.74 + 0.16 * hover),
                                dy: h * 0.06 + drift * 16,
                                angle: -(0.10 + 0.05 * hover),
                                scale: 0.88,
                              ),
                            if (images.length > 2)
                              _screen(
                                images[2],
                                label: 3,
                                width: screenW,
                                height: screenH,
                                dx: screenW * (0.74 + 0.16 * hover),
                                dy: h * 0.06 + drift * 16,
                                angle: 0.10 + 0.05 * hover,
                                scale: 0.88,
                              ),
                            if (images.isNotEmpty)
                              _screen(
                                images[0],
                                label: 1,
                                width: screenW,
                                height: screenH,
                                dx: 0,
                                dy: h * 0.07 - drift * 12 - 10 * hover,
                                angle: 0,
                                scale: 1 + 0.035 * hover,
                              ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _screen(
    String image, {
    required int label,
    required double width,
    required double height,
    required double dx,
    required double dy,
    required double angle,
    required double scale,
  }) {
    return Transform.translate(
      offset: Offset(dx, dy),
      child: Transform.rotate(
        angle: angle,
        child: Transform.scale(
          scale: scale,
          child: SizedBox(
            width: width,
            height: height,
            child: ProjectImage(
              imageUrl: image,
              radius: math.max(10, width * 0.11),
              semanticLabel: '${widget.project.name} screenshot $label',
            ),
          ),
        ),
      ),
    );
  }
}
