import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/interactive_background.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../common/content_frame.dart';
import 'intro_portrait.dart';
import 'intro_text.dart';

/// Hero. Full-bleed interactive backdrop with the introduction on top:
/// side by side on desktop, stacked (text first) on tablet and mobile.
class IntroSection extends StatefulWidget {
  const IntroSection({super.key});

  @override
  State<IntroSection> createState() => _IntroSectionState();
}

class _IntroSectionState extends State<IntroSection> {
  /// Pointer position over the hero, fed to the backdrop's spotlight.
  final ValueNotifier<Offset?> _pointer = ValueNotifier<Offset?>(null);

  @override
  void dispose() {
    _pointer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool desktop = context.isDesktop;

    final Widget content = desktop
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 7, child: IntroText()),
                  SizedBox(width: 56),
                  Expanded(
                    flex: 5,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: IntroPortrait(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 56),
              RevealOnScroll(
                delay: Duration(milliseconds: 1400),
                offset: Offset(0, 12),
                child: _ScrollHint(),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const IntroText(),
              SizedBox(height: context.isMobile ? 48 : 64),
              const IntroPortrait(),
            ],
          );

    return MouseRegion(
      onHover: (event) => _pointer.value = event.localPosition,
      onExit: (_) => _pointer.value = null,
      child: Stack(
        children: [
          Positioned.fill(child: InteractiveBackground(pointer: _pointer)),
          ContentFrame(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: desktop ? math.max(context.height, 720) : 0,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  top: AppConstants.appBarHeight + (desktop ? 32 : 28),
                  bottom: desktop ? 40 : 56,
                ),
                child: content,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Scroll to explore" with a dot that travels down a short track.
class _ScrollHint extends StatefulWidget {
  const _ScrollHint();

  @override
  State<_ScrollHint> createState() => _ScrollHintState();
}

class _ScrollHintState extends State<_ScrollHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _ac.stop();
    } else if (!_ac.isAnimating) {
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
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 36,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: AppColors.borderStrong),
          ),
          child: AnimatedBuilder(
            animation: _ac,
            builder: (context, _) {
              final v = Curves.easeInOut.transform(_ac.value);
              return Align(
                alignment: Alignment(0, -0.55 + v * 1.1),
                child: Opacity(
                  opacity: (1 - (v - 0.5).abs() * 2).clamp(0.0, 1.0),
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(
                      color: AppColors.signal,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 14),
        Text(AppStrings.scrollHint.toUpperCase(), style: AppStyles.label),
      ],
    );
  }
}
