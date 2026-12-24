import 'package:flutter/material.dart';

/// Centralized color tokens for the portfolio.
///
/// Identity: an ink-black canvas, hairline borders instead of heavy cards, the
/// brand violet as the single chromatic voice, and a sparing lime "signal"
/// accent for indices, live status and counters. Legacy field names are kept so
/// existing widgets keep compiling.
abstract class AppColors {
  // ---------------------------------------------------------------------------
  // Brand
  // ---------------------------------------------------------------------------
  static const Color primaryColor = Color(0xFF8B5CF6); // Violet
  static const Color secondaryColor = Color(0xFF6366F1); // Indigo
  static const Color primaryLightAccent = Color(0xFFA78BFA); // Soft violet

  /// Small, high-energy accent. Use for indices, status dots and counters —
  /// never for large fills.
  static const Color signal = Color(0xFFC8F560);

  // ---------------------------------------------------------------------------
  // Surfaces / background
  // ---------------------------------------------------------------------------
  static const Color scaffoldColor = Color(0xFF07070B); // Ink canvas
  static const Color darkColor = Color(0xFF040407);
  static const Color surface = Color(0xFF0E0E15); // Raised panel
  static const Color surfaceHigh = Color(0xFF15151E); // Hovered / nested panel
  static const Color appBarColor = Color(0xB307070B); // Blurred bar tint

  // ---------------------------------------------------------------------------
  // Text
  // ---------------------------------------------------------------------------
  static const Color white = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFFF4F4F6);
  static const Color lightColor = Color(0xFFC3C5D0); // Secondary text
  static const Color lowPriority = Color(0xFF8A8D9B); // Muted text (AA on canvas)

  // ---------------------------------------------------------------------------
  // Lines / borders
  // ---------------------------------------------------------------------------
  static const Color border = Color(0x14FFFFFF); // 8% white hairline
  static const Color borderStrong = Color(0x26FFFFFF); // 15% white

  // ---------------------------------------------------------------------------
  // Translucent surface helpers
  // ---------------------------------------------------------------------------
  static const Color glass = Color(0x0AFFFFFF); // 4% white
  static const Color glassStrong = Color(0x12FFFFFF); // 7% white

  // ---------------------------------------------------------------------------
  // Feedback
  // ---------------------------------------------------------------------------
  static const Color error = Color(0xFFF87171);
  static const Color success = Color(0xFF34D399);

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

  /// Used on display text: lilac fading into the brand violet.
  static const LinearGradient textGradient = LinearGradient(
    colors: [Color(0xFFD9CCFF), primaryLightAccent, primaryColor],
    stops: [0, 0.45, 1],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
