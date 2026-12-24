import 'package:flutter/material.dart';

import '../utils/app_extensions.dart';
import '../utils/app_motion.dart';
import 'scroll_reveal.dart';

/// Slides [child] up from behind a clip edge as [animation] goes 0 → 1.
///
/// The clip is slightly taller than the child so glyph descenders and tight
/// display line-heights are not cut once the text has landed.
class MaskReveal extends StatelessWidget {
  const MaskReveal({super.key, required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      clipper: const _LooseClipper(),
      child: AnimatedBuilder(
        animation: animation,
        child: child,
        builder: (context, child) {
          final v = animation.value;
          if (v >= 1) return child!;
          return FractionalTranslation(
            translation: Offset(0, (1 - v) * 1.4),
            child: child,
          );
        },
      ),
    );
  }
}

class _LooseClipper extends CustomClipper<Rect> {
  const _LooseClipper();

  @override
  Rect getClip(Size size) => Rect.fromLTRB(
        -size.height * 0.2,
        -size.height * 0.12,
        size.width + size.height * 0.2,
        size.height * 1.3,
      );

  @override
  bool shouldReclip(_LooseClipper oldClipper) => false;
}

/// Reveals [text] word by word with a masked slide-up, the first time it
/// scrolls into view. Wraps like normal text and is announced to assistive
/// technology as a single string.
class WordsReveal extends StatefulWidget {
  const WordsReveal({
    super.key,
    required this.text,
    required this.style,
    this.delay = Duration.zero,
    this.stagger = const Duration(milliseconds: 45),
    this.alignment = WrapAlignment.start,
    this.gradient,
    this.header = false,
  });

  final String text;
  final TextStyle style;
  final Duration delay;
  final Duration stagger;
  final WrapAlignment alignment;

  /// Optional gradient painted across the whole block of text.
  final Gradient? gradient;

  /// Marks the text as a heading for assistive technology.
  final bool header;

  @override
  State<WordsReveal> createState() => _WordsRevealState();
}

class _WordsRevealState extends State<WordsReveal>
    with SingleTickerProviderStateMixin, InViewOnce {
  static const Duration _wordDuration = Duration(milliseconds: 800);

  late final List<String> _words = widget.text.split(' ');
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: _wordDuration + widget.stagger * (_words.length - 1),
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

  Animation<double> _wordAnimation(int index) {
    final total = _ac.duration!.inMicroseconds;
    final start = widget.stagger.inMicroseconds * index / total;
    final end = (start + _wordDuration.inMicroseconds / total).clamp(0.0, 1.0);
    return CurvedAnimation(
      parent: _ac,
      curve: Interval(start, end, curve: AppMotion.out),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Width of a space in this style, so words sit exactly as in a paragraph.
    final space = (TextPainter(
      text: TextSpan(text: ' ', style: widget.style),
      textDirection: TextDirection.ltr,
    )..layout())
        .width;

    Widget block = Wrap(
      alignment: widget.alignment,
      spacing: space,
      children: [
        for (var i = 0; i < _words.length; i++)
          MaskReveal(
            animation: _wordAnimation(i),
            child: Text(_words[i], style: widget.style),
          ),
      ],
    );

    if (widget.gradient != null) {
      block = ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) => widget.gradient!.createShader(bounds),
        child: block,
      );
    }

    return Semantics(
      label: widget.text,
      header: widget.header,
      child: ExcludeSemantics(child: block),
    );
  }
}
