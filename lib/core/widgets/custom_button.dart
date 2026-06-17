import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import 'hover_builder.dart';

/// Brand button with two looks:
///  - Filled (pass [backgroundColor]) -> violet->indigo gradient + glow.
///  - Ghost (pass [borderColor]) -> transparent with border that lights up.
///
/// Both animate on hover (lift + glow / fill) and support a [isLoading] state.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.height,
    required this.label,
    this.icon,
    this.backgroundColor,
    this.borderColor,
    this.onPressed,
    this.width,
    this.isLoading = false,
  });

  final Function()? onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? height;
  final IconData? icon;
  final String label;
  final double? width;
  final bool isLoading;

  bool get _filled => backgroundColor != null;

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null && !isLoading;
    return HoverBuilder(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onTap: enabled ? onPressed : null,
      builder: (context, hovered) {
        final bool active = hovered && enabled;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          height: height ?? 54,
          width: width,
          transform: active
              ? (Matrix4.identity()..translate(0.0, -3.0))
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: _filled ? AppColors.brandGradient : null,
            color: _filled
                ? null
                : (active
                    ? AppColors.primaryColor.withOpacity(0.12)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(14),
            border: _filled
                ? null
                : Border.all(
                    color: active
                        ? AppColors.primaryColor
                        : (borderColor ?? AppColors.border),
                    width: 1.4,
                  ),
            boxShadow: _filled
                ? [
                    BoxShadow(
                      color: AppColors.primaryColor
                          .withOpacity(active ? 0.55 : 0.32),
                      blurRadius: active ? 28 : 18,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      valueColor: AlwaysStoppedAnimation(AppColors.white),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: AutoSizeText(
                            label,
                            style: AppStyles.s16.copyWith(
                              color: _filled
                                  ? AppColors.white
                                  : (active
                                      ? AppColors.white
                                      : AppColors.lightColor),
                            ),
                            textAlign: TextAlign.center,
                            minFontSize: 8,
                            maxLines: 1,
                          ),
                        ),
                        if (icon != null) ...[
                          const SizedBox(width: 8),
                          Icon(
                            icon,
                            size: 18,
                            color: _filled || active
                                ? AppColors.white
                                : AppColors.lightColor,
                          ),
                        ],
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}
