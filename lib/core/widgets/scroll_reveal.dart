import 'package:flutter/material.dart';

import '../utils/app_extensions.dart';
import '../utils/app_motion.dart';

/// Exposes the page [ScrollController] to descendants so scroll-driven widgets
/// ([RevealOnScroll], `ScrollLinked`, lazy images…) can react to it.
class ScrollControllerProvider extends InheritedWidget {
  const ScrollControllerProvider({
    super.key,
    required this.controller,
    required super.child,
  });

  final ScrollController controller;

  static ScrollController? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ScrollControllerProvider>()
        ?.controller;
  }

  @override
  bool updateShouldNotify(ScrollControllerProvider oldWidget) =>
      controller != oldWidget.controller;
}

/// Calls [onEnteredView] exactly once, the first time the widget's top edge
/// rises above [inViewThreshold] × viewport height (or immediately if it is
/// already there on first layout). Stops listening afterwards.
mixin InViewOnce<T extends StatefulWidget> on State<T> {
  ScrollController? _inViewScroll;
  bool _entered = false;

  bool get hasEnteredView => _entered;

  /// 1.0 is the bottom edge of the viewport; values above 1 trigger early
  /// (useful for preloading), values below 1 trigger later.
  double get inViewThreshold => 0.9;

  void onEnteredView();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_entered) return;
    final next = ScrollControllerProvider.of(context);
    if (next != _inViewScroll) {
      _inViewScroll?.removeListener(_checkInView);
      _inViewScroll = next;
      _inViewScroll?.addListener(_checkInView);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkInView());
  }

  void _checkInView() {
    if (_entered || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final viewport = MediaQuery.sizeOf(context).height;
    if (top < viewport * inViewThreshold) {
      _entered = true;
      _inViewScroll?.removeListener(_checkInView);
      onEnteredView();
    }
  }

  @override
  void dispose() {
    _inViewScroll?.removeListener(_checkInView);
    super.dispose();
  }
}

/// Fades and slides its [child] in once it scrolls into view. Space is reserved
/// up-front (no layout shift) and reduced-motion users get the final state
/// immediately.
class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offset = const Offset(0, 36),
    this.duration = AppMotion.reveal,
    this.scaleFrom = 1,
  });

  final Widget child;
  final Duration delay;

  /// Where the child starts, relative to its resting position.
  final Offset offset;
  final Duration duration;

  /// Starting scale; 1 disables scaling.
  final double scaleFrom;

  /// Convenience for the nth item of a staggered group.
  static Duration staggered(int index, [Duration step = AppMotion.stagger]) =>
      step * index;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin, InViewOnce {
  late final AnimationController _ac =
      AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _t =
      CurvedAnimation(parent: _ac, curve: AppMotion.out);

  @override
  void didChangeDependencies() {
    if (context.reduceMotion) _ac.value = 1;
    super.didChangeDependencies();
  }

  @override
  void onEnteredView() {
    if (_ac.value == 1) return;
    if (widget.delay == Duration.zero) {
      _ac.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _ac.forward();
      });
    }
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) {
        final v = _t.value;
        if (v == 1) return child!;
        Widget result = Transform.translate(
          offset: widget.offset * (1 - v),
          child: child,
        );
        if (widget.scaleFrom != 1) {
          result = Transform.scale(
            scale: widget.scaleFrom + (1 - widget.scaleFrom) * v,
            child: result,
          );
        }
        return Opacity(opacity: v.clamp(0.0, 1.0), child: result);
      },
    );
  }
}
