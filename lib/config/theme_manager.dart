import 'package:flutter/material.dart';

import '../core/utils/app_colors.dart';
import '../core/utils/app_styles.dart';

abstract class CustomTheme {
  static ThemeData lightTheme() => ThemeData.light();

  static ThemeData darkTheme() {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryColor,
      highlightColor: AppColors.secondaryColor,
      scaffoldBackgroundColor: AppColors.scaffoldColor,
      fontFamily: 'Poppins',
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryColor,
        secondary: AppColors.secondaryColor,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primaryLightAccent,
        selectionColor: AppColors.primaryColor.withValues(alpha: 0.35),
        selectionHandleColor: AppColors.primaryColor,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.surfaceHigh,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.borderStrong),
        ),
        textStyle: AppStyles.s14.copyWith(
          color: AppColors.textPrimary,
          fontSize: 12,
        ),
        waitDuration: const Duration(milliseconds: 400),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thickness: WidgetStateProperty.all(6),
        radius: const Radius.circular(6),
        thumbColor: WidgetStateProperty.all(AppColors.borderStrong),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.glass,
        filled: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        labelStyle: AppStyles.s14.copyWith(color: AppColors.lowPriority),
        floatingLabelStyle:
            AppStyles.s14.copyWith(color: AppColors.primaryLightAccent),
        hintStyle: AppStyles.s14.copyWith(color: AppColors.lowPriority),
        helperStyle: AppStyles.s14.copyWith(
          color: AppColors.lowPriority,
          fontSize: 12,
        ),
        prefixIconColor: AppColors.lowPriority,
        enabledBorder: border(AppColors.border),
        focusedBorder: border(AppColors.primaryColor, 1.6),
        errorBorder: border(AppColors.error),
        focusedErrorBorder: border(AppColors.error, 1.6),
        errorStyle: AppStyles.s14.copyWith(
          color: AppColors.error,
          fontSize: 12,
        ),
      ),
    );
  }
}
