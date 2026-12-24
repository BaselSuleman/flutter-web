import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/text_reveal.dart';
import '../../../../core/widgets/typewriter_text.dart';
import 'intro_actions.dart';

/// Hero copy: greeting, the name at display scale, the rotating role, the
/// introduction and the calls to action — choreographed as one entrance that
/// starts just after the first frame.
class IntroText extends StatefulWidget {
  const IntroText({super.key});

  @override
  State<IntroText> createState() => _IntroTextState();
}

class _IntroTextState extends State<IntroText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1900),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (context.reduceMotion) {
      _ac.value = 1;
    } else {
      // Let the HTML loader finish fading before the entrance begins.
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) _ac.forward();
      });
    }
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  Animation<double> _part(double start, double end) => CurvedAnimation(
        parent: _ac,
        curve: Interval(start, end, curve: AppMotion.out),
      );

  /// Fade + rise for the supporting elements.
  Widget _rise(Animation<double> animation, Widget child) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.35),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool mobile = context.isMobile;

    return LayoutBuilder(
      builder: (context, constraints) {
        // The longest name line is ~4.4em wide; size it to fill the column.
        final double nameSize =
            (constraints.maxWidth / 4.4).clamp(56.0, 136.0);
        final TextStyle nameStyle =
            AppStyles.display(nameSize).copyWith(height: 1.02);
        final double roleSize = context.fluid(19, 28);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _rise(
              _part(0, 0.45),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.signal,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    AppStrings.helloIM.toUpperCase(),
                    style: AppStyles.label.copyWith(color: AppColors.lightColor),
                  ),
                ],
              ),
            ),
            SizedBox(height: mobile ? 18 : 22),
            Semantics(
              header: true,
              label: AppStrings.developerName,
              child: ExcludeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: MaskReveal(
                        animation: _part(0.04, 0.6),
                        child: Text(AppStrings.firstName, style: nameStyle),
                      ),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: MaskReveal(
                        animation: _part(0.12, 0.68),
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (bounds) =>
                              AppColors.textGradient.createShader(bounds),
                          child: Text(AppStrings.lastName, style: nameStyle),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: mobile ? 22 : 30),
            _rise(
              _part(0.32, 0.8),
              // Fixed height: the typewriter must never shift what follows.
              SizedBox(
                height: roleSize * 1.5,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: mobile ? 24 : 40,
                      height: 1.5,
                      color: AppColors.primaryLightAccent,
                    ),
                    SizedBox(width: mobile ? 12 : 16),
                    Flexible(
                      child: TypewriterText(
                        words: AppStrings.roles,
                        cursorColor: AppColors.signal,
                        style: AppStyles.heading(roleSize).copyWith(
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: mobile ? 20 : 26),
            _rise(
              _part(0.42, 0.9),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Text(
                  AppStrings.introMsg,
                  style: mobile ? AppStyles.s17 : AppStyles.s18,
                ),
              ),
            ),
            SizedBox(height: mobile ? 32 : 40),
            _rise(_part(0.52, 1), const IntroActions()),
          ],
        );
      },
    );
  }
}
