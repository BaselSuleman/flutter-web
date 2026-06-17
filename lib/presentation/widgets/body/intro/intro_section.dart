import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/widgets/glow_background.dart';
import 'intro_circle_image_box.dart';
import 'intro_text.dart';

class IntroSection extends StatelessWidget {
  const IntroSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Stack the hero below tablet width — the side-by-side layout needs room
    // for the text column (otherwise the availability pill overflows).
    final bool isMobile = context.width < DeviceType.ipad.getMaxWidth();

    final content = isMobile
        ? const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IntroCircleImageBox(),
              SizedBox(height: 44),
              IntroText(),
            ],
          )
        : const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: IntroText()),
              SizedBox(width: 48),
              IntroCircleImageBox(),
            ],
          );

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRect(child: AnimatedGlowBackground()),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: context.height * 0.92),
            child: Padding(
              padding: EdgeInsets.only(
                top: AppConstants.appBarHeight + 32,
                bottom: 32,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  content,
                  const SizedBox(height: 48),
                  if (!isMobile) const _ScrollHint(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bobbing "scroll" hint shown beneath the hero on larger screens.
class _ScrollHint extends StatefulWidget {
  const _ScrollHint();

  @override
  State<_ScrollHint> createState() => _ScrollHintState();
}

class _ScrollHintState extends State<_ScrollHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (!reduce && !_ac.isAnimating) _ac.repeat(reverse: true);
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Scroll to explore',
          style: TextStyle(
            color: AppColors.lowPriority,
            fontSize: 12,
            letterSpacing: 2,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        AnimatedBuilder(
          animation: _ac,
          builder: (context, child) => Transform.translate(
            offset: Offset(0, _ac.value * 6),
            child: child,
          ),
          child: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.primaryLightAccent,
            size: 28,
          ),
        ),
      ],
    );
  }
}
