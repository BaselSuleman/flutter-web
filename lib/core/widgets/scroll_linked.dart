import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_extensions.dart';
import 'scroll_reveal.dart';

/// Where a widget currently sits relative to the viewport.
@immutable
class ViewportGeometry {
  const ViewportGeometry(this.top, this.height, this.viewport);

  /// Before the first measurement: treated as just below the viewport.
  static const ViewportGeometry unknown = ViewportGeometry(1, 1, 1);

  /// Distance from the viewport's top edge to the widget's top edge.
  final double top;
  final double height;
  final double viewport;

  /// 0 when the widget is about to enter from the bottom, 1 once it has fully
  /// left through the top.
  double get passage =>
      ((viewport - top) / (viewport + height)).clamp(0.0, 1.0);

  /// How much of the widget lies above the line at [anchor] × viewport height
  /// (0 = none, 1 = all of it). Handy for progress lines.
  double filledAt(double anchor) =>
      ((viewport * anchor - top) / height).clamp(0.0, 1.0);
}

/// Rebuilds [builder] with fresh [ViewportGeometry] whenever the page scrolls.
///
/// Geometry is measured in the scroll callback (never during build or layout)
/// and only this widget's subtree rebuilds.
class ScrollLinked extends StatefulWidget {
  const ScrollLinked({super.key, required this.builder, this.child});

  final Widget Function(
    BuildContext context,
    ViewportGeometry geometry,
    Widget? child,
  ) builder;
  final Widget? child;

  @override
  State<ScrollLinked> createState() => _ScrollLinkedState();
}

class _ScrollLinkedState extends State<ScrollLinked> {
  final ValueNotifier<ViewportGeometry> _geometry =
      ValueNotifier<ViewportGeometry>(ViewportGeometry.unknown);
  ScrollController? _scroll;
  bool _wasNearViewport = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = ScrollControllerProvider.of(context);
    if (next != _scroll) {
      _scroll?.removeListener(_measure);
      _scroll = next;
      _scroll?.addListener(_measure);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final height = box.size.height;
    final viewport = MediaQuery.sizeOf(context).height;

    // While the widget stays far off screen its progress cannot change, so
    // skip the rebuild. The update that takes it off screen still goes
    // through, leaving it at its final 0 or 1 state.
    final nearViewport = top < viewport * 1.25 && top + height > -viewport * 0.25;
    if (!nearViewport && !_wasNearViewport) return;
    _wasNearViewport = nearViewport;

    _geometry.value = ViewportGeometry(top, height, viewport);
  }

  @override
  void dispose() {
    _scroll?.removeListener(_measure);
    _geometry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ViewportGeometry>(
      valueListenable: _geometry,
      builder: widget.builder,
      child: widget.child,
    );
  }
}

/// Moves [child] vertically against the scroll direction for a sense of depth.
/// [distance] is the total travel in logical pixels across a full pass through
/// the viewport. Disabled for reduced motion.
class Parallax extends StatelessWidget {
  const Parallax({super.key, required this.child, this.distance = 60});

  final Widget child;
  final double distance;

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return child;
    return ScrollLinked(
      child: child,
      builder: (context, geometry, child) => Transform.translate(
        offset: Offset(0, (0.5 - geometry.passage) * distance),
        child: child,
      ),
    );
  }
}

/// Thin gradient bar showing how far down the page the visitor has scrolled.
class ScrollProgressBar extends StatelessWidget {
  const ScrollProgressBar({super.key, required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: SizedBox(
          height: 2,
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              double progress = 0;
              if (controller.hasClients &&
                  controller.position.hasContentDimensions &&
                  controller.position.maxScrollExtent > 0) {
                progress = (controller.offset /
                        controller.position.maxScrollExtent)
                    .clamp(0.0, 1.0);
              }
              return Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: progress,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.brandGradientHorizontal,
                    ),
                    child: SizedBox.expand(),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
