import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/typewriter_text.dart';
import 'intro_actions.dart';

class IntroText extends StatelessWidget {
  const IntroText({super.key});

  @override
  Widget build(BuildContext context) {
    // isMobile drives stacked/centered layout (matches IntroSection's switch);
    // isCompact drives smaller type until there's desktop room.
    final bool isMobile = context.width < DeviceType.ipad.getMaxWidth();
    final bool isCompact =
        context.width < DeviceType.smallScreenLaptop.getMaxWidth();
    final CrossAxisAlignment cross =
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: cross,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _AvailabilityBadge(),
        const SizedBox(height: 24),
        Text(
          AppStrings.helloIM,
          style: isCompact
              ? AppStyles.s16.copyWith(
                  color: AppColors.lightColor, fontWeight: FontWeight.w400)
              : AppStyles.s24.copyWith(
                  color: AppColors.lightColor, fontWeight: FontWeight.w400),
          textAlign: _align(isMobile),
        ),
        const SizedBox(height: 6),
        ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.brandGradientHorizontal.createShader(bounds),
          child: Text(
            AppStrings.developerName,
            style: (isCompact ? AppStyles.s32 : AppStyles.s52).copyWith(
              color: Colors.white,
              fontSize: isCompact ? 40 : 66,
            ),
            textAlign: _align(isMobile),
            softWrap: true,
          ),
        ),
        const SizedBox(height: 14),
        // Rotating role with typewriter effect
        Align(
          alignment: isMobile ? Alignment.center : Alignment.centerLeft,
          child: TypewriterText(
            words: AppStrings.roles,
            style: (isCompact ? AppStyles.s24 : AppStyles.s32).copyWith(
              color: AppColors.primaryLightAccent,
              fontWeight: FontWeight.w600,
              fontSize: isCompact ? 22 : 30,
            ),
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: isMobile ? double.infinity : context.width / 2.6,
          child: Text(
            AppStrings.introMsg,
            style: isCompact ? AppStyles.s16 : AppStyles.s18,
            textAlign: _align(isMobile),
            softWrap: true,
          ),
        ),
        const SizedBox(height: 34),
        const IntoActions(),
      ],
    );
  }

  TextAlign _align(bool isMobile) =>
      isMobile ? TextAlign.center : TextAlign.start;
}

/// "Available for new projects" pill with a pulsing status dot.
class _AvailabilityBadge extends StatefulWidget {
  const _AvailabilityBadge();

  @override
  State<_AvailabilityBadge> createState() => _AvailabilityBadgeState();
}

class _AvailabilityBadgeState extends State<_AvailabilityBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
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
    const green = Color(0xFF34D399);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 10,
            height: 10,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _ac,
                  builder: (context, _) {
                    final v = _ac.value;
                    return Container(
                      width: 10 + v * 8,
                      height: 10 + v * 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: green.withOpacity((1 - v) * 0.5),
                      ),
                    );
                  },
                ),
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: green,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            AppStrings.availability,
            style: AppStyles.s14.copyWith(
              color: AppColors.lightColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
