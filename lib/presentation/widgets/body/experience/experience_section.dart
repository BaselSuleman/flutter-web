import 'package:flutter/material.dart';

import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../common/section_header.dart';
import 'achievements.dart';
import 'experience_timeline.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          index: '03',
          eyebrow: 'Experience',
          title: AppStrings.experienceTitle,
        ),
        SizedBox(height: context.isMobile ? 40 : 64),
        const ExperienceTimeline(),
        SizedBox(height: context.isMobile ? 72 : 112),
        const Achievements(),
      ],
    );
  }
}
