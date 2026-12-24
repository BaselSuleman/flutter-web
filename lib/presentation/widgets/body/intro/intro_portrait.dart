import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../core/widgets/tilt.dart';

/// Portrait card for the hero. Tilts in 3D toward the pointer with the photo,
/// glare and two floating badges moving at different depths, so the card reads
/// as a physical object rather than a flat image.
class IntroPortrait extends StatefulWidget {
  const IntroPortrait({super.key});

  @override
  State<IntroPortrait> createState() => _IntroPortraitState();
}

class _IntroPortraitState extends State<IntroPortrait>
    with SingleTickerProviderStateMixin {
  static const double _radius = 30;

  /// Drives the slow up/down drift of the floating badges.
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _float.stop();
    } else if (!_float.isAnimating) {
      _float.repeat();
    }
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  Widget _floating({
    required double phase,
    required Offset tilt,
    required Widget child,
  }) {
    return AnimatedBuilder(
      animation: _float,
      child: child,
      builder: (context, child) {
        final drift = math.sin(_float.value * 2 * math.pi + phase) * 7;
        return Transform.translate(
          offset: Offset(tilt.dx * 16, tilt.dy * 16 + drift),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appsShipped = AppConstants.stats[1];

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = math.min(constraints.maxWidth, 460);
        final double height = width / (context.isMobile ? 0.9 : 0.84);

        return RevealOnScroll(
          delay: const Duration(milliseconds: 600),
          duration: const Duration(milliseconds: 1300),
          offset: const Offset(0, 48),
          scaleFrom: 0.94,
          child: SizedBox(
            width: width,
            height: height,
            child: Tilt(
              builder: (context, tilt) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Ambient glow behind the card.
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(_radius),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor
                                  .withValues(alpha: 0.34),
                              blurRadius: 110,
                              spreadRadius: -18,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(_radius),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Photo, slightly oversized so it can slide
                            // against the tilt without showing its edges.
                            Transform.translate(
                              offset: tilt * -10,
                              child: Transform.scale(
                                scale: 1.1,
                                child: Image.asset(
                                  AppAssets.devImg,
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                  semanticLabel:
                                      'Portrait of ${AppStrings.developerName}',
                                ),
                              ),
                            ),
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  stops: [0.5, 1],
                                  colors: [
                                    Color(0x0007070B),
                                    Color(0xE607070B),
                                  ],
                                ),
                              ),
                            ),
                            // Glare that follows the tilt.
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: RadialGradient(
                                  center: Alignment(tilt.dx, tilt.dy),
                                  radius: 1.1,
                                  colors: [
                                    Colors.white.withValues(
                                      alpha: 0.10 * tilt.distance.clamp(0.0, 1.0),
                                    ),
                                    Colors.white.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 22,
                              right: 22,
                              bottom: 20,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppStrings.developerName,
                                    style: AppStyles.s16,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    AppStrings.roles.first.toUpperCase(),
                                    style: AppStyles.label
                                        .copyWith(fontSize: 10.5),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(_radius),
                            border: Border.all(color: AppColors.borderStrong),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -16,
                      top: height * 0.12,
                      child: _floating(
                        phase: 0,
                        tilt: tilt,
                        child: _Badge(
                          leading: SvgPicture.asset(
                            AppAssets.flutterLogo,
                            width: 20,
                            height: 20,
                          ),
                          title: 'Flutter & Dart',
                        ),
                      ),
                    ),
                    Positioned(
                      right: -14,
                      bottom: height * 0.24,
                      child: _floating(
                        phase: math.pi,
                        tilt: tilt,
                        child: _Badge(
                          leading: Text(
                            appsShipped.value,
                            style: AppStyles.heading(20)
                                .copyWith(color: AppColors.signal, height: 1),
                          ),
                          title: appsShipped.label.replaceAll('\n', ' '),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.leading, required this.title});

  final Widget leading;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xF015151E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderStrong),
        boxShadow: const [
          BoxShadow(
            color: Color(0x80000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 10),
          Text(
            title,
            style: AppStyles.s14.copyWith(
              color: AppColors.textPrimary,
              fontSize: 13,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
