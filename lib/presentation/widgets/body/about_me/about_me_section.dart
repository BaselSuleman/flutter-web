import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/hover_builder.dart';
import '../../../../core/widgets/scroll_linked.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../data/models/custom_service.dart';
import '../../common/section_header.dart';
import 'experience_info.dart';

/// About: the positioning statement on one side, the story (which lights up
/// word by word as it is scrolled through) and the two disciplines on the
/// other, closed by the headline numbers.
class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    const header = SectionHeader(
      index: '01',
      eyebrow: 'About me',
      title: AppStrings.aboutTitle,
      maxTitleWidth: 560,
    );
    const story = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ScrollLitText(text: AppStrings.aboutMeMsg),
        SizedBox(height: 44),
        _Services(),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (context.isDesktop)
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 5, child: header),
              SizedBox(width: 72),
              Expanded(flex: 6, child: story),
            ],
          )
        else ...[
          header,
          SizedBox(height: context.isMobile ? 32 : 44),
          story,
        ],
        SizedBox(height: context.isMobile ? 56 : 88),
        const ExperienceInfo(),
      ],
    );
  }
}

/// A paragraph whose words brighten from muted to full strength as the block
/// travels up the viewport — reading progress made visible.
class _ScrollLitText extends StatelessWidget {
  const _ScrollLitText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final style = AppStyles.heading(context.fluid(20, 28)).copyWith(
      fontWeight: FontWeight.w400,
      height: 1.55,
      letterSpacing: -0.3,
    );
    if (context.reduceMotion) return Text(text, style: style);

    final words = text.split(' ');
    return Semantics(
      label: text,
      child: ExcludeSemantics(
        child: ScrollLinked(
          builder: (context, geometry, _) {
            // 0 → 1 while the block moves from 85% to 35% of the viewport.
            final travel = geometry.viewport * 0.5;
            final progress =
                ((geometry.viewport * 0.85 - geometry.top) / travel)
                    .clamp(0.0, 1.0);
            final lit = progress * (words.length + 4);
            return Text.rich(
              TextSpan(
                children: [
                  for (var i = 0; i < words.length; i++)
                    TextSpan(
                      text: i == words.length - 1 ? words[i] : '${words[i]} ',
                      style: TextStyle(
                        color: Color.lerp(
                          AppColors.lowPriority.withValues(alpha: 0.45),
                          AppColors.textPrimary,
                          ((lit - i) / 4).clamp(0.0, 1.0),
                        ),
                      ),
                    ),
                ],
              ),
              style: style,
            );
          },
        ),
      ),
    );
  }
}

/// The two disciplines offered, as a ruled list rather than cards.
class _Services extends StatelessWidget {
  const _Services();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RevealOnScroll(
          child: Text(
            AppStrings.servicesIOffer.toUpperCase(),
            style: AppStyles.label,
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < AppConstants.services.length; i++)
          RevealOnScroll(
            delay: RevealOnScroll.staggered(i + 1),
            child: _ServiceRow(service: AppConstants.services[i]),
          ),
      ],
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service});

  final CustomService service;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: AppMotion.base,
          curve: AppMotion.out,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: hovered
                    ? AppColors.primaryLightAccent.withValues(alpha: 0.6)
                    : AppColors.border,
              ),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedScale(
                scale: hovered ? 1.12 : 1,
                duration: AppMotion.slow,
                curve: AppMotion.out,
                child: Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.glass,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: SvgPicture.asset(service.logo, width: 22, height: 22),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(service.service, style: AppStyles.s16),
                    const SizedBox(height: 4),
                    Text(service.description, style: AppStyles.s14),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
