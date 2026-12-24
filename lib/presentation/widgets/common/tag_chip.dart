import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_motion.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/widgets/hover_builder.dart';

/// Small hairline pill for a technology, capability or platform. Brightens
/// and lifts slightly under the pointer.
class TagChip extends StatelessWidget {
  const TagChip({super.key, required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: AppMotion.base,
          curve: AppMotion.out,
          transform: Matrix4.translationValues(0, hovered ? -2 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: hovered
                ? AppColors.primaryColor.withValues(alpha: 0.14)
                : AppColors.glass,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: hovered
                  ? AppColors.primaryLightAccent.withValues(alpha: 0.7)
                  : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 13,
                  color: hovered
                      ? AppColors.white
                      : AppColors.primaryLightAccent,
                ),
                const SizedBox(width: 7),
              ],
              Flexible(
                child: Text(
                  label,
                  style: AppStyles.s14.copyWith(
                    fontSize: 13,
                    height: 1.3,
                    color: hovered ? AppColors.white : AppColors.lightColor,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
