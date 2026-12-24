import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../data/models/project.dart';
import '../../common/staggered_wrap.dart';
import '../../common/tag_chip.dart';
import 'project_actions.dart';
import 'project_showcase.dart';

/// Large editorial presentation of one project: the screenshot showcase on
/// one side and the write-up on the other, alternating sides down the page
/// ([reversed]). Stacks (showcase first) below the desktop breakpoint.
class FeaturedProject extends StatelessWidget {
  const FeaturedProject({
    super.key,
    required this.project,
    required this.index,
    this.reversed = false,
  });

  final Project project;
  final int index;
  final bool reversed;

  @override
  Widget build(BuildContext context) {
    final bool desktop = context.isDesktop;

    final media = RevealOnScroll(
      offset: desktop ? Offset(reversed ? 48 : -48, 0) : const Offset(0, 40),
      duration: const Duration(milliseconds: 1100),
      child: AspectRatio(
        aspectRatio: desktop ? 1.1 : (context.isMobile ? 1.0 : 1.5),
        child: ProjectShowcase(project: project),
      ),
    );

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        RevealOnScroll(
          offset: const Offset(0, 20),
          child: Row(
            children: [
              Text(
                (index + 1).toString().padLeft(2, '0'),
                style: AppStyles.label.copyWith(color: AppColors.signal),
              ),
              const SizedBox(width: 12),
              Container(width: 32, height: 1, color: AppColors.borderStrong),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  project.category.toUpperCase(),
                  style: AppStyles.label,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        RevealOnScroll(
          delay: RevealOnScroll.staggered(1),
          offset: const Offset(0, 24),
          child: Semantics(
            header: true,
            child: Text(
              project.name,
              style: AppStyles.heading(context.fluid(30, 52)),
            ),
          ),
        ),
        const SizedBox(height: 16),
        RevealOnScroll(
          delay: RevealOnScroll.staggered(2),
          offset: const Offset(0, 24),
          child: Text(
            project.description,
            style: AppStyles.s17.copyWith(fontSize: 16),
          ),
        ),
        if (project.tags.isNotEmpty) ...[
          const SizedBox(height: 22),
          StaggeredWrap(
            delay: const Duration(milliseconds: 300),
            children: [for (final tag in project.tags) TagChip(label: tag)],
          ),
        ],
        const SizedBox(height: 30),
        RevealOnScroll(
          delay: RevealOnScroll.staggered(4),
          offset: const Offset(0, 20),
          child: ProjectActions(project: project),
        ),
      ],
    );

    if (!desktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [media, const SizedBox(height: 28), info],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      textDirection: reversed ? TextDirection.rtl : TextDirection.ltr,
      children: [
        Expanded(flex: 6, child: media),
        SizedBox(width: context.fluid(48, 96)),
        Expanded(
          flex: 5,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: info,
          ),
        ),
      ],
    );
  }
}
