import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../utils/app_colors.dart';
import '../utils/app_extensions.dart';

/// An endlessly scrolling horizontal strip of [children].
///
/// The strip is laid out three times side by side and translated by a ticker;
/// once it has moved by exactly one strip width it wraps, which is invisible.
/// Edges fade into the page color. Static when reduced motion is requested.
class Marquee extends StatefulWidget {
  const Marquee({
    super.key,
    required this.children,
    required this.height,
    this.gap = 0,
    this.speed = 42,
  });

  final List<Widget> children;
  final double height;
  final double gap;

  /// Logical pixels per second.
  final double speed;

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  final GlobalKey _stripKey = GlobalKey();
  final ValueNotifier<double> _offset = ValueNotifier<double>(0);
  late final Ticker _ticker = createTicker(_onTick);
  double _stripWidth = 0;

  void _onTick(Duration elapsed) {
    if (_stripWidth <= 0) return;
    _offset.value =
        (elapsed.inMicroseconds / 1e6 * widget.speed) % _stripWidth;
  }

  void _measure() {
    final width = _stripKey.currentContext?.size?.width ?? 0;
    if (width != _stripWidth) _stripWidth = width;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _measure();
    });
    if (context.reduceMotion) {
      if (_ticker.isActive) _ticker.stop();
    } else if (!_ticker.isActive) {
      _ticker.start();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _offset.dispose();
    super.dispose();
  }

  Widget _strip({Key? key}) {
    return Row(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final child in widget.children)
          Padding(padding: EdgeInsets.only(right: widget.gap), child: child),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRect(
            child: OverflowBox(
              alignment: Alignment.centerLeft,
              minWidth: 0,
              maxWidth: double.infinity,
              child: RepaintBoundary(
                child: ValueListenableBuilder<double>(
                  valueListenable: _offset,
                  builder: (context, offset, child) => Transform.translate(
                    offset: Offset(-offset, 0),
                    child: child,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _strip(key: _stripKey),
                      // Decorative repeats.
                      ExcludeSemantics(child: _strip()),
                      ExcludeSemantics(child: _strip()),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const _EdgeFade(alignment: Alignment.centerLeft),
          const _EdgeFade(alignment: Alignment.centerRight),
        ],
      ),
    );
  }
}

class _EdgeFade extends StatelessWidget {
  const _EdgeFade({required this.alignment});

  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final left = alignment == Alignment.centerLeft;
    return Align(
      alignment: alignment,
      child: IgnorePointer(
        child: Container(
          width: context.isMobile ? 40 : 120,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: left ? Alignment.centerLeft : Alignment.centerRight,
              end: left ? Alignment.centerRight : Alignment.centerLeft,
              colors: const [AppColors.scaffoldColor, Color(0x0007070B)],
            ),
          ),
        ),
      ),
    );
  }
}
