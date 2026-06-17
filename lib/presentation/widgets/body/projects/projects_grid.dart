import 'package:flutter/material.dart';

import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import 'project_item.dart';

class ProjectsGrid extends StatelessWidget {
  const ProjectsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final int crossAxisCount = _getCrossAxisCount(context.width);
    final projects = AppConstants.projects;

    if (crossAxisCount == 1) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: projects.length,
        separatorBuilder: (context, index) => const SizedBox(height: 20),
        itemBuilder: (context, index) => RevealOnScroll(
          child: ProjectItem(project: projects[index]),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 20.0;
        final cardWidth =
            (constraints.maxWidth - (crossAxisCount - 1) * spacing) /
                crossAxisCount;
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: spacing,
          runSpacing: spacing,
          children: List.generate(projects.length, (index) {
            return RevealOnScroll(
              delay: Duration(milliseconds: 90 * (index % crossAxisCount)),
              child: SizedBox(
                width: cardWidth,
                height: 560,
                child: ProjectItem(project: projects[index]),
              ),
            );
          }),
        );
      },
    );
  }

  int _getCrossAxisCount(double deviceWidth) {
    final int count = AppConstants.projects.length;
    if (deviceWidth < DeviceType.ipad.getMaxWidth()) {
      return 1;
    } else if (deviceWidth < DeviceType.smallScreenLaptop.getMaxWidth()) {
      return 2;
    } else if (deviceWidth < DeviceType.largeScreenDesktop.getMaxWidth()) {
      return 3;
    } else {
      return count > 3 ? 3 : count;
    }
  }
}
