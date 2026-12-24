import 'package:flutter/material.dart';

import 'app_enums.dart';

extension AppBarHeaderExtension on AppBarHeaders {
  String getString() {
    switch (this) {
      case AppBarHeaders.home:
        return 'Home';
      case AppBarHeaders.aboutMe:
        return 'About';
      case AppBarHeaders.expertise:
        return 'Expertise';
      case AppBarHeaders.experience:
        return 'Experience';
      case AppBarHeaders.projects:
        return 'Projects';
      case AppBarHeaders.contact:
        return 'Contact';
    }
  }
}

/// Layout breakpoints (logical px). One place, so sections agree on when the
/// layout changes instead of each picking its own numbers.
abstract class Breakpoints {
  static const double mobile = 640; // below: single column, touch-first
  static const double tablet = 1024; // below: stacked sections, compact nav
  static const double wide = 1440;
}

extension MediaQueryExtension on BuildContext {
  Size get _size => MediaQuery.sizeOf(this);
  double get width => _size.width;
  double get height => _size.height;

  bool get isMobile => width < Breakpoints.mobile;
  bool get isTablet => width >= Breakpoints.mobile && width < Breakpoints.tablet;
  bool get isDesktop => width >= Breakpoints.tablet;

  /// True when the platform asks for reduced motion
  /// (`prefers-reduced-motion` on the web).
  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;

  /// Shared page gutter. The app bar and the body both use it so their edges
  /// line up.
  double get hPadding {
    final w = width;
    if (w < 480) return 20;
    if (w < Breakpoints.mobile) return 24;
    if (w < Breakpoints.tablet) return 36;
    if (w < Breakpoints.wide) return 56;
    return 72;
  }

  /// Vertical rhythm between major sections.
  double get sectionGap {
    if (isMobile) return 88;
    if (isTablet) return 120;
    return 160;
  }

  /// Linearly scales a size between [min] (at 360px wide) and [max]
  /// (at 1440px wide), clamped at both ends.
  double fluid(double min, double max) {
    final t = ((width - 360) / (1440 - 360)).clamp(0.0, 1.0);
    return min + (max - min) * t;
  }
}
