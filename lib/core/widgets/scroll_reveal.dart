import 'package:flutter/material.dart';

/// Exposes the page [ScrollController] to descendants so [RevealOnScroll]
/// widgets can trigger their entrance animation when they enter the viewport.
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

/// Fades + slides its [child] in once it scrolls into view (or immediately if
/// already visible on load). Reserves layout space up-front to avoid layout
/// shift, and fully respects the platform "reduce motion" setting.
class RevealOnScroll extends StatefulWidget {
  const RevealOnScroll({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offsetY = 44,
    this.duration = const Duration(milliseconds: 650),
  });

  final Widget child;
  final Duration delay;
  final double offsetY;
  final Duration duration;

  @override
  State<RevealOnScroll> createState() => _RevealOnScrollState();
}

class _RevealOnScrollState extends State<RevealOnScroll>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac =
      AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _t =
      CurvedAnimation(parent: _ac, curve: Curves.easeOutCubic);

  ScrollController? _scroll;
  bool _shown = false;
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (_reduceMotion) {
      _ac.value = 1;
      return;
    }
    final next = ScrollControllerProvider.of(context);
    if (next != _scroll) {
      _scroll?.removeListener(_maybeReveal);
      _scroll = next;
      _scroll?.addListener(_maybeReveal);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeReveal());
  }

  void _maybeReveal() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final dy = box.localToGlobal(Offset.zero).dy;
    final screenH = MediaQuery.of(context).size.height;
    if (dy < screenH * 0.9) {
      _shown = true;
      _scroll?.removeListener(_maybeReveal);
      Future.delayed(widget.delay, () {
        if (mounted) _ac.forward();
      });
    }
  }

  @override
  void dispose() {
    _scroll?.removeListener(_maybeReveal);
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_reduceMotion) return widget.child;
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: _t.value,
          child: Transform.translate(
            offset: Offset(0, (1 - _t.value) * widget.offsetY),
            child: child,
          ),
        );
      },
    );
  }
}
