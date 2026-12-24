import 'package:flutter/material.dart';

import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import 'social_medial_icons.dart';

/// Direct ways to get in touch: email, the two phone lines and social links.
class ContactIntro extends StatelessWidget {
  const ContactIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("LET'S CONNECT", style: AppStyles.label),
        const SizedBox(height: 14),
        const Text(AppStrings.contactDirect, style: AppStyles.s17),
        const SizedBox(height: 26),
        const EmailBtn(),
        const MobileIconBtn(
          icon: AppAssets.syriaFlag,
          phone: "+963 938 510 998",
        ),
        const MobileIconBtn(
          icon: AppAssets.uaeFlag,
          phone: "+971 55 744 7560",
        ),
        const SizedBox(height: 28),
        const SocialMediaIcons(),
      ],
    );
  }
}
