import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/widgets/scroll_reveal.dart';
import '../../../core/widgets/text_reveal.dart';

/// Numbered eyebrow used above section titles: `02 ── EXPERTISE`.
class SectionLabel extends StatelessWidget {
  const SectionLabel({super.key, required this.label, this.index});

  final String label;
  final String? index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (index != null) ...[
          Text(
            index!,
            style: AppStyles.label.copyWith(color: AppColors.signal),
          ),
          const SizedBox(width: 12),
        ],
        Container(width: 32, height: 1, color: AppColors.borderStrong),
        const SizedBox(width: 12),
        Flexible(child: Text(label.toUpperCase(), style: AppStyles.label)),
      ],
    );
  }
}

/// Consistent section heading: a numbered label, a large title that reveals
/// word by word, and an optional supporting line.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.index,
    this.subtitle,
    this.maxTitleWidth = 820,
    this.maxSubtitleWidth = 620,
  });

  final String eyebrow;
  final String title;
  final String? index;
  final String? subtitle;
  final double maxTitleWidth;
  final double maxSubtitleWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RevealOnScroll(
          offset: const Offset(-16, 0),
          child: SectionLabel(label: eyebrow, index: index),
        ),
        SizedBox(height: context.isMobile ? 18 : 26),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxTitleWidth),
          child: WordsReveal(
            text: title,
            header: true,
            style: AppStyles.heading(context.fluid(32, 60)),
          ),
        ),
        if (subtitle != null) ...[
          SizedBox(height: context.isMobile ? 16 : 22),
          RevealOnScroll(
            delay: const Duration(milliseconds: 200),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxSubtitleWidth),
              child: Text(
                subtitle!,
                style: context.isMobile ? AppStyles.s17 : AppStyles.s18,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
