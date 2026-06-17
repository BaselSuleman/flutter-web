import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/app_enums.dart';
import 'package:portfolio/core/utils/app_extensions.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../common/section_header.dart';
import 'contact_form.dart';
import 'contact_intro.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isWide = context.width > DeviceType.ipad.getMaxWidth();

    return Padding(
      padding: const EdgeInsets.only(top: 80, bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RevealOnScroll(
            child: SectionHeader(
              eyebrow: 'Contact',
              title: AppStrings.contactWithMe,
              subtitle: AppStrings.contactMsg,
              maxSubtitleWidth: 620,
            ),
          ),
          const SizedBox(height: 48),
          RevealOnScroll(
            delay: const Duration(milliseconds: 100),
            child: isWide
                ? const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: ContactIntro()),
                      SizedBox(width: 48),
                      Expanded(flex: 6, child: ContactForm()),
                    ],
                  )
                : const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ContactIntro(),
                      SizedBox(height: 36),
                      ContactForm(),
                    ],
                  ),
          ),
          const SizedBox(height: 72),
          Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 24),
          Center(
            child: Text(
              '© 2026 ${AppStrings.developerName} · Designed & built with Flutter',
              style: AppStyles.s14.copyWith(color: AppColors.lowPriority),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
