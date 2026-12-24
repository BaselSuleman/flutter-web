import 'package:flutter/material.dart';

import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../common/content_frame.dart';
import '../../common/section_header.dart';
import 'contact_form.dart';
import 'contact_intro.dart';
import 'footer.dart';

/// Contact: direct lines beside the message form, closed by the footer.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    const intro = RevealOnScroll(child: ContactIntro());
    const form = RevealOnScroll(
      delay: Duration(milliseconds: 120),
      child: ContactForm(),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContentFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                index: '05',
                eyebrow: AppStrings.contactWithMe,
                title: AppStrings.contactHeadline,
                subtitle: AppStrings.contactMsg,
                maxTitleWidth: 900,
              ),
              SizedBox(height: context.isMobile ? 40 : 72),
              if (context.isDesktop)
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: intro),
                    SizedBox(width: 72),
                    Expanded(flex: 6, child: form),
                  ],
                )
              else ...[
                intro,
                const SizedBox(height: 44),
                form,
              ],
            ],
          ),
        ),
        SizedBox(height: context.isMobile ? 72 : 120),
        const Footer(),
      ],
    );
  }
}
