import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import 'social_medial_icons.dart';

class ContactIntro extends StatelessWidget {
  const ContactIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Let's connect",
          style: AppStyles.s24.copyWith(color: AppColors.white),
        ),
        const SizedBox(height: 10),
        Text(
          'Prefer a direct line? Reach me on any of these — I usually reply within a day.',
          style: AppStyles.s16.copyWith(
            color: AppColors.lowPriority,
            fontWeight: FontWeight.w400,
          ),
          softWrap: true,
        ),
        const SizedBox(height: 22),
        const SocialMediaIcons(),
        const SizedBox(height: 22),
        const EmailBtn(),
        const MobileIconBtn(
          icon: "assets/images/syria.svg",
          phone: "+963 938 510 998",
        ),
        const MobileIconBtn(
          icon: "assets/images/uae.svg",
          phone: "+971 55 744 7560",
        ),
      ],
    );
  }
}
