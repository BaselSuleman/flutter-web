import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class AppStyles {
  static TextStyle s52 = TextStyle(
    color: AppColors.white,
    fontSize: 52,
    fontWeight: FontWeight.bold,
    letterSpacing: -1.5,
  );
  static TextStyle s32 = TextStyle(
    color: AppColors.white,
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );
  static TextStyle s28 = TextStyle(
    color: AppColors.primaryColor,
    fontSize: 28,
    fontWeight: FontWeight.w600,
  );
  static TextStyle s24 = TextStyle(
    color: AppColors.white,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  static TextStyle s18 = TextStyle(
    color: AppColors.lightColor,
    fontSize: 18,
    fontWeight: FontWeight.normal,
    height: 1.6,
  );
  static TextStyle s17 = TextStyle(
    color: AppColors.lightColor,
    fontSize: 17,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static TextStyle s16 = TextStyle(
    color: AppColors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static TextStyle s14 = TextStyle(
    color: AppColors.lowPriority,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
}
