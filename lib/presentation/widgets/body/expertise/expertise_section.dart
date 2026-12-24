import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/hover_builder.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../core/widgets/text_reveal.dart';
import '../../../../data/models/skill_group.dart';
import '../../common/section_header.dart';
import 'architecture_diagram.dart';
import 'skills_bento.dart';

/// Expertise: the skills grid, then how those skills are applied — the
/// architecture diagram alongside the principles behind it.
class ExpertiseSection extends StatelessWidget {
  const ExpertiseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool desktop = context.isDesktop;

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RevealOnScroll(
          offset: Offset(-16, 0),
          child: SectionLabel(label: 'Architecture & engineering'),
        ),
        const SizedBox(height: 22),
        WordsReveal(
          text: AppStrings.architectureTitle,
          header: true,
          style: AppStyles.heading(context.fluid(26, 40)),
        ),
        const SizedBox(height: 16),
        const RevealOnScroll(
          delay: Duration(milliseconds: 150),
          child: Text(AppStrings.architectureMsg, style: AppStyles.s17),
        ),
      ],
    );
    const diagram = RevealOnScroll(child: ArchitectureDiagram());
    const principles = _Principles();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          index: '02',
          eyebrow: 'Expertise',
          title: AppStrings.expertiseTitle,
          subtitle: AppStrings.expertiseMsg,
        ),
        SizedBox(height: context.isMobile ? 36 : 56),
        const SkillsBento(),
        SizedBox(height: context.isMobile ? 72 : 112),
        if (desktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(flex: 6, child: diagram),
              const SizedBox(width: 72),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [intro, const SizedBox(height: 36), principles],
                ),
              ),
            ],
          )
        else ...[
          intro,
          const SizedBox(height: 32),
          diagram,
          const SizedBox(height: 40),
          principles,
        ],
      ],
    );
  }
}

/// Principles and practices as a ruled, numbered list — two columns when
/// there is room.
class _Principles extends StatelessWidget {
  const _Principles();

  @override
  Widget build(BuildContext context) {
    const items = AppConstants.principles;
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 24.0;
        final int columns = constraints.maxWidth >= 460 ? 2 : 1;
        final double width =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          children: [
            for (var i = 0; i < items.length; i++)
              SizedBox(
                width: width,
                child: RevealOnScroll(
                  delay: RevealOnScroll.staggered(i ~/ columns),
                  offset: const Offset(0, 20),
                  child: _PrincipleRow(principle: items[i], index: i),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PrincipleRow extends StatelessWidget {
  const _PrincipleRow({required this.principle, required this.index});

  final Principle principle;
  final int index;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: AppMotion.base,
          curve: AppMotion.out,
          padding: EdgeInsets.only(
            top: 16,
            bottom: 18,
            left: hovered ? 6 : 0,
          ),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: hovered
                    ? AppColors.primaryLightAccent.withValues(alpha: 0.7)
                    : AppColors.border,
              ),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 34,
                child: Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(
                    (index + 1).toString().padLeft(2, '0'),
                    style: AppStyles.label.copyWith(color: AppColors.signal),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(principle.name, style: AppStyles.s16),
                    const SizedBox(height: 4),
                    Text(principle.description, style: AppStyles.s14),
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
