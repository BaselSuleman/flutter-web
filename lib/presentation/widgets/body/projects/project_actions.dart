import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/link_opener.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../data/models/project.dart';

/// Outbound links for a project (stores, live preview, source, APK).
///
/// In the featured layout the first available link is the primary, filled
/// button; in [compact] cards every link is a smaller ghost button.
class ProjectActions extends StatelessWidget {
  const ProjectActions({super.key, required this.project, this.compact = false});

  final Project project;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    // Priority order; the first available action becomes the primary.
    final actions = <_Action>[
      if (project.previewLink != null)
        _Action('Preview', project.previewLink!, 'Preview',
            Icons.open_in_new_rounded),
      if (project.hasAppStore)
        _Action('App Store', project.appStore!, 'App Store',
            FontAwesomeIcons.apple),
      if (project.hasGooglePlay)
        _Action('Play Store', project.googlePlay!, 'Play Store',
            FontAwesomeIcons.googlePlay),
      if (project.githubRepoLink != null)
        _Action('Github', project.githubRepoLink!, 'Github',
            FontAwesomeIcons.github),
      if (project.driveUrl != null)
        _Action('Download Apk', project.driveUrl!, 'Download APK',
            Icons.south_rounded),
    ];

    if (actions.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (var i = 0; i < actions.length; i++)
          CustomButton(
            label: actions[i].label,
            icon: actions[i].icon,
            height: compact ? 44 : 54,
            backgroundColor:
                !compact && i == 0 ? AppColors.textPrimary : null,
            borderColor: AppColors.borderStrong,
            onPressed: () => LinkOpener.open(
              'Project ${actions[i].logName}: ${project.name}',
              actions[i].url,
            ),
          ),
      ],
    );
  }
}

class _Action {
  const _Action(this.label, this.url, this.logName, this.icon);
  final String label;
  final String url;
  final String logName;
  final IconData icon;
}
