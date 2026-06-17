import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';

/// Consistent section heading: a small gradient eyebrow label, a bold title,
/// and an optional supporting line. Used by About / Projects / Contact.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.center = false,
    this.maxSubtitleWidth = 640,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final bool center;
  final double maxSubtitleWidth;

  @override
  Widget build(BuildContext context) {
    final cross =
        center ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = center ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: cross,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 2,
              decoration: BoxDecoration(
                gradient: AppColors.brandGradientHorizontal,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text(eyebrow.toUpperCase(), style: AppStyles.eyebrow),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: AppStyles.s32,
          textAlign: textAlign,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxSubtitleWidth),
            child: Text(
              subtitle!,
              style: AppStyles.s17.copyWith(color: AppColors.lowPriority),
              textAlign: textAlign,
              softWrap: true,
            ),
          ),
        ],
      ],
    );
  }
}
