import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../core/widgets/spotlight_card.dart';
import '../../../../data/models/project.dart';
import '../../../blocs/home_bloc/home_bloc.dart';
import '../../common/section_header.dart';
import 'featured_project.dart';
import 'project_card.dart';

/// Projects: the first few get a large alternating editorial layout, the rest
/// follow in a compact grid that ends with a prompt to get in touch.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const projects = AppConstants.projects;
    const featuredCount = AppConstants.featuredProjectCount;
    final featured = projects.take(featuredCount).toList();
    final more = projects.skip(featuredCount).toList();
    final double rowGap =
        context.isMobile ? 72 : (context.isDesktop ? 128 : 96);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          index: '04',
          eyebrow: 'Projects',
          title: AppStrings.featuredProjects,
          subtitle: AppStrings.projectsMsg,
        ),
        SizedBox(height: context.isMobile ? 44 : 80),
        for (var i = 0; i < featured.length; i++) ...[
          if (i != 0) SizedBox(height: rowGap),
          FeaturedProject(
            project: featured[i],
            index: i,
            reversed: i.isOdd,
          ),
        ],
        if (more.isNotEmpty) ...[
          SizedBox(height: rowGap),
          const RevealOnScroll(
            offset: Offset(-16, 0),
            child: SectionLabel(label: AppStrings.moreProjects),
          ),
          const SizedBox(height: 28),
          _MoreProjectsGrid(projects: more),
        ],
      ],
    );
  }
}

class _MoreProjectsGrid extends StatelessWidget {
  const _MoreProjectsGrid({required this.projects});

  final List<Project> projects;

  static const double _gap = 16;

  @override
  Widget build(BuildContext context) {
    final int columns = context.isDesktop ? 3 : (context.isMobile ? 1 : 2);
    final bool inRows = columns > 1;

    final cells = <Widget>[
      for (var i = 0; i < projects.length; i++)
        RevealOnScroll(
          delay: RevealOnScroll.staggered(i % columns),
          child: ProjectCard(project: projects[i], fill: inRows),
        ),
      RevealOnScroll(
        delay: RevealOnScroll.staggered(projects.length % columns),
        child: const _ContactTile(),
      ),
    ];

    if (!inRows) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < cells.length; i++) ...[
            if (i != 0) const SizedBox(height: _gap),
            cells[i],
          ],
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final double cellWidth =
            (constraints.maxWidth - _gap * (columns - 1)) / columns;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var start = 0; start < cells.length; start += columns) ...[
              if (start != 0) const SizedBox(height: _gap),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = start;
                        i < start + columns && i < cells.length;
                        i++) ...[
                      if (i != start) const SizedBox(width: _gap),
                      SizedBox(
                        // The final cell (the contact tile) widens to take
                        // any columns left empty in the last row.
                        width: i == cells.length - 1
                            ? cellWidth * (start + columns - i) +
                                _gap * (start + columns - i - 1)
                            : cellWidth,
                        child: cells[i],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Closing tile of the grid: an invitation to start the next project.
class _ContactTile extends StatelessWidget {
  const _ContactTile();

  @override
  Widget build(BuildContext context) {
    return SpotlightCard(
      radius: 24,
      color: AppColors.surfaceHigh,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'NEXT',
            style: AppStyles.label.copyWith(color: AppColors.signal),
          ),
          const SizedBox(height: 14),
          Text(
            'Have a project in mind?',
            style: AppStyles.heading(context.fluid(26, 34)),
          ),
          const SizedBox(height: 12),
          const Text(AppStrings.contactMsg, style: AppStyles.s14),
          const SizedBox(height: 26),
          CustomButton(
            label: AppStrings.contactMe,
            icon: Icons.arrow_forward_rounded,
            backgroundColor: AppColors.textPrimary,
            onPressed: () => context.read<HomeBloc>().add(
                  ChangeAppBarHeadersIndex(AppBarHeaders.contact.index),
                ),
          ),
        ],
      ),
    );
  }
}
