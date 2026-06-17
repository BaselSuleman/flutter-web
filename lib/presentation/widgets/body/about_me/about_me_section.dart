import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import 'about_me_intro.dart';
import 'experience_info.dart';
import 'experience_timeline.dart';
import 'tech_stack.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RevealOnScroll(child: AboutMeIntro()),
          const SizedBox(height: 20),
          RevealOnScroll(
            delay: const Duration(milliseconds: 80),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                AppStrings.aboutMeMsg,
                style: AppStyles.s17.copyWith(color: AppColors.lowPriority),
                softWrap: true,
              ),
            ),
          ),
          const SizedBox(height: 44),
          const RevealOnScroll(
            delay: Duration(milliseconds: 120),
            child: ExperienceInfo(),
          ),
          const SizedBox(height: 64),
          const RevealOnScroll(child: TechStack()),
          const SizedBox(height: 80),
          const ExperienceTimeline(),
        ],
      ),
    );
  }
}
