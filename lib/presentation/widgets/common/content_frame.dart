import 'package:flutter/material.dart';

import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_extensions.dart';

/// Centers page content within the shared max width and gutters. Full-bleed
/// sections (hero backdrop, marquee) sit outside it; everything else inside.
class ContentFrame extends StatelessWidget {
  const ContentFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.hPadding),
          child: child,
        ),
      ),
    );
  }
}
