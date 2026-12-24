import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/marquee.dart';

/// Full-bleed strip of core technologies that scrolls endlessly under the
/// hero, separating it from the rest of the page.
class TechMarquee extends StatelessWidget {
  const TechMarquee({super.key});

  @override
  Widget build(BuildContext context) {
    final double size = context.fluid(17, 24);
    return Semantics(
      label: 'Core technologies: ${AppConstants.marquee.join(', ')}',
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border.symmetric(
              horizontal: BorderSide(color: AppColors.border),
            ),
          ),
          child: Marquee(
            height: context.isMobile ? 60 : 78,
            children: [
              for (final item in AppConstants.marquee)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item,
                      style: AppStyles.heading(size)
                          .copyWith(color: AppColors.lightColor),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.isMobile ? 22 : 34,
                      ),
                      child: Transform.rotate(
                        angle: math.pi / 4,
                        child: Container(
                          width: 7,
                          height: 7,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
