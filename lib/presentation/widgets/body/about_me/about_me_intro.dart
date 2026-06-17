import 'package:flutter/material.dart';

import '../../../../core/utils/app_strings.dart';
import '../../common/section_header.dart';

class AboutMeIntro extends StatelessWidget {
  const AboutMeIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return const SectionHeader(
      eyebrow: 'About me',
      title: AppStrings.aboutTitle,
      subtitle: null,
    );
  }
}
