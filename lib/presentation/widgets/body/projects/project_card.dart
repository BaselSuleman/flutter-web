import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/spotlight_card.dart';
import '../../../../data/models/project.dart';
import '../../common/tag_chip.dart';
import 'project_actions.dart';
import 'project_showcase.dart';

/// Compact project tile for the grid under the featured projects: showcase on
/// top, write-up below.
///
/// With [fill] the tile is being stretched to its row's height, so the links
/// are pinned to the bottom edge and line up across the row.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project, this.fill = false});

  final Project project;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final details = Padding(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Text(project.category.toUpperCase(), style: AppStyles.label),
          const SizedBox(height: 10),
          Semantics(
            header: true,
            child: Text(project.name, style: AppStyles.s24),
          ),
          const SizedBox(height: 10),
          Text(project.description, style: AppStyles.s14),
          if (project.tags.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final tag in project.tags) TagChip(label: tag)],
            ),
          ],
          if (fill) const Spacer() else const SizedBox(height: 22),
          if (fill) const SizedBox(height: 22),
          ProjectActions(project: project, compact: true),
        ],
      ),
    );

    return SpotlightCard(
      padding: EdgeInsets.zero,
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Container(
            height: 300,
            margin: const EdgeInsets.all(6),
            child: ProjectShowcase(
              project: project,
              radius: 19,
              framed: false,
            ),
          ),
          const Divider(height: 1, thickness: 1, color: AppColors.border),
          if (fill) Expanded(child: details) else details,
        ],
      ),
    );
  }
}
