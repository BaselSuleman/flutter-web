import 'package:flutter/material.dart';
import 'package:portfolio/data/models/project.dart';
import 'package:universal_html/html.dart' as html;
import 'package:portfolio/core/services/firebase_service.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';

class ProjectActions extends StatelessWidget {
  const ProjectActions({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    // Priority order; the first available action becomes the primary (filled).
    final actions = <_Action>[
      if (project.previewLink != null)
        _Action('Preview', project.previewLink!, 'Preview'),
      if (project.appStore != null)
        _Action('App Store', project.appStore!, 'App Store'),
      if (project.googlePlay != null)
        _Action('Play Store', project.googlePlay!, 'Play Store'),
      if (project.githubRepoLink != null)
        _Action('Github', project.githubRepoLink!, 'Github'),
      if (project.driveUrl != null)
        _Action('Download Apk', project.driveUrl!, 'Download APK'),
    ];

    if (actions.isEmpty) return const SizedBox.shrink();

    final buttons = <Widget>[];
    for (var i = 0; i < actions.length; i++) {
      final a = actions[i];
      buttons.add(
        Expanded(
          child: CustomButton(
            label: a.label,
            backgroundColor: i == 0 ? AppColors.primaryColor : null,
            borderColor: i == 0 ? null : AppColors.border,
            onPressed: () {
              FirebaseService.instance
                  .logLinkClick('Project ${a.logName}: ${project.name}', a.url);
              html.window.open(a.url, '_blank');
            },
          ),
        ),
      );
      if (i != actions.length - 1) buttons.add(const SizedBox(width: 12));
    }

    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: buttons);
  }
}

class _Action {
  const _Action(this.label, this.url, this.logName);
  final String label;
  final String url;
  final String logName;
}
