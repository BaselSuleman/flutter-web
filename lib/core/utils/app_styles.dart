import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Type system for the portfolio (Poppins).
///
/// Three voices:
///  - [display] / [heading]: bold, tightly tracked, short line-height. Sizes are
///    passed in so sections can scale them fluidly with the viewport.
///  - body ([s18], [s17], [s16], [s14]): regular weight, generous line-height.
///  - [label]: small uppercase, widely tracked — the "technical" voice used for
///    eyebrows, indices and metadata.
abstract class AppStyles {
  /// Hero-scale text. Tracking tightens proportionally with size.
  static TextStyle display(double size) => TextStyle(
        color: AppColors.textPrimary,
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.045 * size,
        height: 1.0,
      );

  /// Section titles and large statements.
  static TextStyle heading(double size) => TextStyle(
        color: AppColors.textPrimary,
        fontSize: size,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.035 * size,
        height: 1.12,
      );

  static const TextStyle s52 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 52,
    fontWeight: FontWeight.bold,
    letterSpacing: -2,
    height: 1.05,
  );
  static const TextStyle s32 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    letterSpacing: -1,
    height: 1.15,
  );
  static const TextStyle s24 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.6,
    height: 1.25,
  );
  static const TextStyle s18 = TextStyle(
    color: AppColors.lightColor,
    fontSize: 18,
    fontWeight: FontWeight.normal,
    height: 1.7,
  );
  static const TextStyle s17 = TextStyle(
    color: AppColors.lightColor,
    fontSize: 17,
    fontWeight: FontWeight.normal,
    height: 1.7,
  );
  static const TextStyle s16 = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
    height: 1.4,
  );
  static const TextStyle s14 = TextStyle(
    color: AppColors.lowPriority,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.6,
  );

  /// Small uppercase label / eyebrow. Callers upper-case the string.
  static const TextStyle label = TextStyle(
    color: AppColors.lowPriority,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 2.2,
    height: 1.4,
  );

  /// Legacy alias of [label] in the brand tint.
  static const TextStyle eyebrow = TextStyle(
    color: AppColors.primaryLightAccent,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 2.2,
    height: 1.4,
  );
}
