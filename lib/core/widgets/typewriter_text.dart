import 'dart:async';

import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

/// Cycles through [words] with a typing / deleting effect and a blinking
/// caret. Falls back to a static first word when reduce-motion is enabled.
class TypewriterText extends StatefulWidget {
  const TypewriterText({
    super.key,
    required this.words,
    required this.style,
    this.cursorColor,
    this.typingSpeed = const Duration(milliseconds: 90),
    this.deletingSpeed = const Duration(milliseconds: 45),
    this.holdDuration = const Duration(milliseconds: 1400),
  });

  final List<String> words;
  final TextStyle style;
  final Color? cursorColor;
  final Duration typingSpeed;
  final Duration deletingSpeed;
  final Duration holdDuration;

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  Timer? _timer;
  int _wordIndex = 0;
  int _charCount = 0;
  bool _deleting = false;
  bool _started = false;
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (_started) return;
    _started = true;
    if (!_reduceMotion) _tick();
  }

  void _tick() {
    if (!mounted) return;
    final word = widget.words[_wordIndex];
    Duration next;
    if (!_deleting) {
      _charCount++;
      if (_charCount >= word.length) {
        _deleting = true;
        next = widget.holdDuration;
      } else {
        next = widget.typingSpeed;
      }
    } else {
      _charCount--;
      if (_charCount <= 0) {
        _deleting = false;
        _wordIndex = (_wordIndex + 1) % widget.words.length;
        next = widget.typingSpeed;
      } else {
        next = widget.deletingSpeed;
      }
    }
    setState(() {});
    _timer = Timer(next, _tick);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cursorColor = widget.cursorColor ?? AppColors.primaryColor;
    final text = _reduceMotion
        ? widget.words.first
        : widget.words[_wordIndex].substring(0, _charCount);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Flexible(
          child: Text(text, style: widget.style, softWrap: true),
        ),
        const SizedBox(width: 2),
        FadeTransition(
          opacity: _reduceMotion
              ? const AlwaysStoppedAnimation(1)
              : _CaretBlink(_blink),
          child: Container(
            width: 3,
            height: (widget.style.fontSize ?? 24) * 0.95,
            margin: const EdgeInsets.only(bottom: 2),
            decoration: BoxDecoration(
              color: cursorColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ],
    );
  }
}

/// Square-wave opacity for a crisp blink instead of a smooth fade.
class _CaretBlink extends Animation<double>
    with AnimationWithParentMixin<double> {
  _CaretBlink(this._parent);
  final Animation<double> _parent;

  @override
  Animation<double> get parent => _parent;

  @override
  double get value => _parent.value < 0.5 ? 1 : 0;
}
