import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_motion.dart';
import 'scroll_reveal.dart';

/// An asset image that is only decoded once it is about to scroll into view,
/// then fades in over a flat placeholder. Size comes from the parent, so there
/// is no layout shift when it loads.
class LazyAssetImage extends StatefulWidget {
  const LazyAssetImage({
    super.key,
    required this.asset,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.semanticLabel,
  });

  final String asset;
  final BoxFit fit;
  final Alignment alignment;
  final String? semanticLabel;

  @override
  State<LazyAssetImage> createState() => _LazyAssetImageState();
}

class _LazyAssetImageState extends State<LazyAssetImage> with InViewOnce {
  // Start loading roughly one viewport before the image becomes visible.
  @override
  double get inViewThreshold => 1.8;

  @override
  void onEnteredView() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surfaceHigh,
      child: !hasEnteredView
          ? const SizedBox.expand()
          : Image.asset(
              widget.asset,
              fit: widget.fit,
              alignment: widget.alignment,
              semanticLabel: widget.semanticLabel,
              excludeFromSemantics: widget.semanticLabel == null,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded) return child;
                return AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: AppMotion.slow,
                  curve: Curves.easeOut,
                  child: child,
                );
              },
            ),
    );
  }
}
