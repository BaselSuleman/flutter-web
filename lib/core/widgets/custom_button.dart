import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_motion.dart';
import '../utils/app_styles.dart';
import 'magnetic.dart';

/// Brand button with two looks:
///  - Filled (pass [backgroundColor]) -> light pill; on hover a violet fill
///    sweeps across and the icon badge inverts.
///  - Ghost (pass [borderColor]) -> hairline pill that brightens on hover.
///
/// Both respond to hover, press and keyboard focus (Enter / Space activate),
/// and support an [isLoading] state. Filled buttons are magnetic by default.
class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    this.height,
    required this.label,
    this.icon,
    this.backgroundColor,
    this.borderColor,
    this.onPressed,
    this.width,
    this.isLoading = false,
    this.magnetic,
  });

  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? height;
  final IconData? icon;
  final String label;
  final double? width;
  final bool isLoading;

  /// Defaults to true for filled buttons and false for ghost buttons.
  final bool? magnetic;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  bool get _filled => widget.backgroundColor != null;
  bool get _enabled => widget.onPressed != null && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final bool active = (_hovered || _focused) && _enabled;
    final double height = widget.height ?? 54;
    final Color foreground = _filled
        ? (active ? AppColors.white : AppColors.scaffoldColor)
        : (active ? AppColors.white : AppColors.lightColor);

    Widget button = AnimatedScale(
      scale: _pressed ? 0.97 : 1,
      duration: AppMotion.fast,
      curve: AppMotion.out,
      child: AnimatedContainer(
        duration: AppMotion.base,
        curve: AppMotion.out,
        height: height,
        width: widget.width,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: _filled
              ? AppColors.textPrimary
              : (active ? AppColors.glassStrong : Colors.transparent),
          borderRadius: BorderRadius.circular(height / 2),
          border: Border.all(
            color: _focused
                ? AppColors.primaryLightAccent
                : _filled
                    ? Colors.transparent
                    : (active
                        ? AppColors.white.withValues(alpha: 0.4)
                        : (widget.borderColor ?? AppColors.borderStrong)),
            width: 1.2,
          ),
          boxShadow: _filled && active
              ? [
                  BoxShadow(
                    color: AppColors.primaryColor.withValues(alpha: 0.45),
                    blurRadius: 32,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_filled)
              Positioned.fill(
                child: AnimatedFractionallySizedBox(
                  duration: AppMotion.slow,
                  curve: AppMotion.out,
                  alignment: Alignment.centerLeft,
                  widthFactor: active ? 1 : 0,
                  child: const DecoratedBox(
                    decoration:
                        BoxDecoration(gradient: AppColors.brandGradient),
                  ),
                ),
              ),
            widget.isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      valueColor: AlwaysStoppedAnimation(foreground),
                    ),
                  )
                : _content(active, foreground),
          ],
        ),
      ),
    );

    button = Semantics(
      button: true,
      enabled: _enabled,
      label: widget.label,
      excludeSemantics: true,
      child: FocusableActionDetector(
        enabled: _enabled,
        mouseCursor:
            _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (v) => setState(() => _hovered = v),
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _enabled ? widget.onPressed : null,
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          child: button,
        ),
      ),
    );

    return (widget.magnetic ?? _filled) ? Magnetic(child: button) : button;
  }

  Widget _content(bool active, Color foreground) {
    final hasIcon = widget.icon != null;
    return Padding(
      padding: EdgeInsets.only(left: 24, right: hasIcon && _filled ? 8 : 24),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: AnimatedDefaultTextStyle(
              duration: AppMotion.base,
              style: AppStyles.s16.copyWith(
                fontFamily: 'Poppins',
                color: foreground,
                fontSize: 15,
                letterSpacing: 0,
              ),
              child: Text(
                widget.label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.fade,
                softWrap: false,
              ),
            ),
          ),
          if (hasIcon) ...[
            SizedBox(width: _filled ? 14 : 10),
            _filled
                ? AnimatedContainer(
                    duration: AppMotion.base,
                    curve: AppMotion.out,
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          active ? AppColors.white : AppColors.scaffoldColor,
                    ),
                    child: _icon(
                      active,
                      active ? AppColors.scaffoldColor : AppColors.white,
                    ),
                  )
                : _icon(active, foreground),
          ],
        ],
      ),
    );
  }

  /// The icon nudges forward on hover.
  Widget _icon(bool active, Color color) {
    return AnimatedSlide(
      duration: AppMotion.base,
      curve: AppMotion.out,
      offset: active ? const Offset(0.12, 0) : Offset.zero,
      child: Icon(widget.icon, size: 17, color: color),
    );
  }
}
