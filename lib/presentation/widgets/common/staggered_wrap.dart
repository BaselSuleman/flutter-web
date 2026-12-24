import 'package:flutter/material.dart';

import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_motion.dart';
import '../../../core/widgets/scroll_reveal.dart';

/// A [Wrap] whose children pop in one after another the first time it scrolls
/// into view. Layout is final from the start; only opacity and scale animate.
class StaggeredWrap extends StatefulWidget {
  const StaggeredWrap({
    super.key,
    required this.children,
    this.spacing = 8,
    this.runSpacing = 8,
    this.delay = Duration.zero,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final Duration delay;

  @override
  State<StaggeredWrap> createState() => _StaggeredWrapState();
}

class _StaggeredWrapState extends State<StaggeredWrap>
    with SingleTickerProviderStateMixin, InViewOnce {
  static const int _itemMs = 420;
  static const int _stepMs = 55;

  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: Duration(
      milliseconds: _itemMs + _stepMs * (widget.children.length - 1),
    ),
  );

  @override
  void didChangeDependencies() {
    if (context.reduceMotion) _ac.value = 1;
    super.didChangeDependencies();
  }

  @override
  void onEnteredView() {
    if (_ac.value == 1) return;
    Future.delayed(widget.delay, () {
      if (mounted) _ac.forward();
    });
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = _ac.duration!.inMilliseconds;
    return Wrap(
      spacing: widget.spacing,
      runSpacing: widget.runSpacing,
      children: [
        for (var i = 0; i < widget.children.length; i++)
          _item(
            CurvedAnimation(
              parent: _ac,
              curve: Interval(
                _stepMs * i / total,
                (_stepMs * i + _itemMs) / total,
                curve: AppMotion.out,
              ),
            ),
            widget.children[i],
          ),
      ],
    );
  }

  Widget _item(Animation<double> animation, Widget child) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
        child: child,
      ),
    );
  }
}
