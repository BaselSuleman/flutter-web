import 'package:flutter/material.dart';

import '../utils/app_extensions.dart';
import '../utils/app_motion.dart';
import 'scroll_reveal.dart';

/// Counts up to the number at the start of [value] (e.g. "13+" → 0…13 then
/// "+") the first time it scrolls into view. The final text's width is
/// reserved from the start so nothing shifts while it counts.
class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    required this.style,
    this.suffixStyle,
  });

  final String value;
  final TextStyle style;

  /// Style for the non-numeric tail ("+"). Defaults to [style].
  final TextStyle? suffixStyle;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin, InViewOnce {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final Animation<double> _t =
      CurvedAnimation(parent: _ac, curve: AppMotion.out);

  late final int _digits =
      RegExp(r'^\d+').firstMatch(widget.value)?.group(0)?.length ?? 0;
  late final int _target =
      _digits == 0 ? 0 : int.parse(widget.value.substring(0, _digits));
  late final String _suffix = widget.value.substring(_digits);

  @override
  void didChangeDependencies() {
    if (context.reduceMotion) _ac.value = 1;
    super.didChangeDependencies();
  }

  @override
  void onEnteredView() {
    if (_ac.value != 1) _ac.forward();
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  Widget _text(String number) {
    return Text.rich(
      TextSpan(
        text: number,
        style: widget.style,
        children: [
          TextSpan(text: _suffix, style: widget.suffixStyle ?? widget.style),
        ],
      ),
      maxLines: 1,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.value,
      child: ExcludeSemantics(
        child: Stack(
          children: [
            // Invisible final value: fixes the size.
            Opacity(opacity: 0, child: _text('$_target')),
            Positioned(
              left: 0,
              top: 0,
              child: AnimatedBuilder(
                animation: _t,
                builder: (context, _) =>
                    _text('${(_target * _t.value).round()}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
