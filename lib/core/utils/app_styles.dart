import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Type scale for the portfolio (Poppins).
///
/// Weight hierarchy: Bold (700) for display/headings, SemiBold (600) for
/// titles/labels, Regular (400) for body. Negative tracking on large display
/// text for a tighter, more premium feel; generous line-height on body for
/// readability.
abstract class AppStyles {
  static const TextStyle s52 = TextStyle(
    color: AppColors.white,
    fontSize: 52,
    fontWeight: FontWeight.bold,
    letterSpacing: -1.5,
    height: 1.05,
  );
  static const TextStyle s32 = TextStyle(
    color: AppColors.white,
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
    height: 1.15,
  );
  static const TextStyle s28 = TextStyle(
    color: AppColors.primaryColor,
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );
  static const TextStyle s24 = TextStyle(
    color: AppColors.white,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.2,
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
    height: 1.6,
  );
  static const TextStyle s16 = TextStyle(
    color: AppColors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );
  static const TextStyle s14 = TextStyle(
    color: AppColors.lowPriority,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );
  // Small uppercase eyebrow / label
  static const TextStyle eyebrow = TextStyle(
    color: AppColors.primaryLightAccent,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 3,
  );
}
