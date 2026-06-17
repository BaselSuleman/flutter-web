import 'package:flutter/material.dart';

import '../../../../core/utils/app_strings.dart';
import '../../common/section_header.dart';

class ProjectsIntro extends StatelessWidget {
  const ProjectsIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionHeader(
      eyebrow: 'Portfolio',
      title: AppStrings.featuredProjects,
      subtitle: AppStrings.projectsMsg,
      maxSubtitleWidth: 680,
    );
  }
}
