import 'package:flutter/animation.dart';

/// Shared motion tokens so every animation on the page speaks the same
/// language: one family of easing curves and a small set of durations.
abstract class AppMotion {
  /// Fast start, long soft landing. The default for entrances.
  static const Curve out = Cubic(0.16, 1, 0.3, 1);

  /// Symmetric ease for elements that move between two resting states.
  static const Curve inOut = Cubic(0.65, 0, 0.35, 1);

  static const Duration fast = Duration(milliseconds: 180);
  static const Duration base = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 520);
  static const Duration reveal = Duration(milliseconds: 900);

  /// Delay between consecutive items of a staggered group.
  static const Duration stagger = Duration(milliseconds: 80);
}
