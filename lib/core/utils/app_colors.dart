import 'package:flutter/material.dart';

/// Centralized color tokens for the portfolio.
///
/// Brand identity: a violet -> indigo gradient on a deep near-black canvas,
/// with glass surfaces and soft glows. Legacy field names are preserved so
/// existing widgets keep compiling while new semantic tokens are added.
abstract class AppColors {
  // ---------------------------------------------------------------------------
  // Brand
  // ---------------------------------------------------------------------------
  static const Color primaryColor = Color(0xFF8B5CF6); // Vibrant violet
  static const Color secondaryColor = Color(0xFF6366F1); // Vibrant indigo
  static const Color primaryLightAccent = Color(0xFFA78BFA); // Soft violet

  // ---------------------------------------------------------------------------
  // Surfaces / background
  // ---------------------------------------------------------------------------
  static const Color scaffoldColor = Color(0xFF0A0A0F); // Deep near-black canvas
  static const Color darkColor = Color(0xFF020617); // Slate 950
  static const Color surface = Color(0xFF12121A); // Card base
  static const Color surfaceAlt = Color(0xFF0F172A); // Slate 900 (legacy cards)
  static const Color primaryLight = Color(0xFF0F172A); // Legacy alias
  static const Color appBarColor = Color(0xCC0A0A0F); // Blurred bar tint

  // ---------------------------------------------------------------------------
  // Text
  // ---------------------------------------------------------------------------
  static const Color white = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFFF8FAFC); // Slate 50
  static const Color lightColor = Color(0xFFE2E8F0); // Slate 200 (secondary)
  static const Color lowPriority = Color(0xFF94A3B8); // Slate 400 (muted)

  // ---------------------------------------------------------------------------
  // Lines / borders
  // ---------------------------------------------------------------------------
  static Color border = Colors.white.withOpacity(0.08);
  static Color borderStrong = Colors.white.withOpacity(0.14);

  // ---------------------------------------------------------------------------
  // Glass surface helpers
  // ---------------------------------------------------------------------------
  static Color glass = Colors.white.withOpacity(0.04);
  static Color glassStrong = Colors.white.withOpacity(0.06);

  // ---------------------------------------------------------------------------
  // Gradients
  // ---------------------------------------------------------------------------
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primaryColor, secondaryColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient brandGradientHorizontal = LinearGradient(
    colors: [primaryLightAccent, primaryColor, secondaryColor],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
