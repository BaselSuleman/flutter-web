import 'package:flutter/material.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../data/models/responsive_size.dart';

/// Profile avatar with a slowly rotating violet->indigo gradient ring and a
/// soft glow. The photo stays upright while only the ring spins.
class IntroCircleImageBox extends StatefulWidget {
  const IntroCircleImageBox({super.key});

  @override
  State<IntroCircleImageBox> createState() => _IntroCircleImageBoxState();
}

class _IntroCircleImageBoxState extends State<IntroCircleImageBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (!reduce && !_ac.isAnimating) _ac.repeat();
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsiveSize = ResponsiveSize(
      deviceWidth: context.width,
      mobileSize: context.width * .62,
      ipadSize: context.width * .4,
      smallScreenSize: context.width * .29,
    );
    final double size = (responsiveSize.getSize()! - 40.0).clamp(180.0, 420.0);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft glow halo
          Container(
            width: size * 0.92,
            height: size * 0.92,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withOpacity(0.35),
                  blurRadius: 80,
                  spreadRadius: 6,
                ),
                BoxShadow(
                  color: AppColors.secondaryColor.withOpacity(0.22),
                  blurRadius: 50,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          // Rotating gradient ring
          RotationTransition(
            turns: _ac,
            child: Container(
              width: size,
              height: size,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    AppColors.primaryColor,
                    AppColors.secondaryColor,
                    AppColors.primaryLightAccent,
                    AppColors.primaryColor,
                  ],
                ),
              ),
            ),
          ),
          // Inner gap (canvas color)
          Container(
            width: size - 8,
            height: size - 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.scaffoldColor,
            ),
          ),
          // Photo
          ClipOval(
            child: SizedBox(
              width: size - 20,
              height: size - 20,
              child: Image.asset(
                AppAssets.devImg,
                fit: BoxFit.cover,
                semanticLabel: 'Portrait of Bassel Suleman',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
