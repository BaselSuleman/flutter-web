import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../data/models/skill_group.dart';

/// Interactive diagram of the layered architecture.
///
/// The layers are stacked outermost-first with "depends on" connectors
/// between them. One layer is expanded at a time: the diagram cycles through
/// them on its own until the visitor hovers or taps a layer, after which it
/// follows the visitor. A pulse runs down the connectors to show the
/// direction of dependency.
class ArchitectureDiagram extends StatefulWidget {
  const ArchitectureDiagram({super.key});

  @override
  State<ArchitectureDiagram> createState() => _ArchitectureDiagramState();
}

class _ArchitectureDiagramState extends State<ArchitectureDiagram>
    with SingleTickerProviderStateMixin {
  static const layers = AppConstants.architectureLayers;

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );
  Timer? _autoCycle;
  int _selected = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _pulse.stop();
      _autoCycle?.cancel();
      _autoCycle = null;
      return;
    }
    if (!_pulse.isAnimating) _pulse.repeat();
    _autoCycle ??= Timer.periodic(const Duration(seconds: 4), (_) {
      if (mounted) setState(() => _selected = (_selected + 1) % layers.length);
    });
  }

  void _select(int index) {
    _autoCycle?.cancel();
    if (index != _selected) setState(() => _selected = index);
  }

  @override
  void dispose() {
    _autoCycle?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < layers.length; i++) ...[
          _LayerSlab(
            layer: layers[i],
            index: i,
            selected: i == _selected,
            onSelect: () => _select(i),
          ),
          if (i != layers.length - 1) _Connector(pulse: _pulse),
        ],
      ],
    );
  }
}

class _LayerSlab extends StatelessWidget {
  const _LayerSlab({
    required this.layer,
    required this.index,
    required this.selected,
    required this.onSelect,
  });

  final ArchitectureLayer layer;
  final int index;
  final bool selected;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '${layer.name} layer. ${layer.description}',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => onSelect(),
        child: GestureDetector(
          onTap: onSelect,
          behavior: HitTestBehavior.opaque,
          child: ExcludeSemantics(
            child: AnimatedContainer(
              duration: AppMotion.slow,
              curve: AppMotion.out,
              padding: EdgeInsets.all(context.isMobile ? 18 : 24),
              decoration: BoxDecoration(
                color: selected ? AppColors.surfaceHigh : AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: selected
                      ? AppColors.primaryLightAccent.withValues(alpha: 0.7)
                      : AppColors.border,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor
                        .withValues(alpha: selected ? 0.22 : 0),
                    blurRadius: 40,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AnimatedContainer(
                        duration: AppMotion.base,
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected
                              ? AppColors.signal
                              : AppColors.borderStrong,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(layer.name, style: AppStyles.s24),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        layer.role.toUpperCase(),
                        style: AppStyles.label.copyWith(fontSize: 10.5),
                      ),
                    ],
                  ),
                  // Description only for the selected layer; the slab grows
                  // and shrinks smoothly around it.
                  AnimatedSize(
                    duration: AppMotion.slow,
                    curve: AppMotion.out,
                    alignment: Alignment.topLeft,
                    child: SizedBox(
                      width: double.infinity,
                      child: selected
                          ? Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                layer.description,
                                style: AppStyles.s14
                                    .copyWith(color: AppColors.lightColor),
                              ),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final part in layer.parts)
                        _Part(label: part, lit: selected),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Part extends StatelessWidget {
  const _Part({required this.label, required this.lit});

  final String label;
  final bool lit;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppMotion.slow,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: lit
            ? AppColors.primaryColor.withValues(alpha: 0.16)
            : AppColors.glass,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: lit
              ? AppColors.primaryColor.withValues(alpha: 0.4)
              : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: AppStyles.s14.copyWith(
          fontSize: 12.5,
          height: 1.3,
          color: lit ? AppColors.textPrimary : AppColors.lowPriority,
        ),
      ),
    );
  }
}

/// The link between two layers: a line with a pulse travelling toward the
/// inner layer, labelled with the direction of dependency.
class _Connector extends StatelessWidget {
  const _Connector({required this.pulse});

  final Animation<double> pulse;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        children: [
          const SizedBox(width: 28),
          SizedBox(
            width: 9,
            child: CustomPaint(
              size: const Size(9, 44),
              painter: _ConnectorPainter(pulse),
            ),
          ),
          const SizedBox(width: 14),
          Text(
            'DEPENDS ON',
            style: AppStyles.label.copyWith(fontSize: 10, letterSpacing: 1.8),
          ),
        ],
      ),
    );
  }
}

class _ConnectorPainter extends CustomPainter {
  _ConnectorPainter(this.pulse) : super(repaint: pulse);

  final Animation<double> pulse;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final line = Paint()
      ..color = AppColors.borderStrong
      ..strokeWidth = 1;
    canvas.drawLine(Offset(x, 4), Offset(x, size.height - 4), line);

    // Arrow head pointing at the inner layer.
    final tip = Offset(x, size.height - 3);
    canvas.drawLine(tip, tip + const Offset(-4, -5), line);
    canvas.drawLine(tip, tip + const Offset(4, -5), line);

    // Travelling pulse, fading in and out at the ends.
    final t = pulse.value;
    final y = 4 + (size.height - 8) * t;
    final alpha = (1 - (t - 0.5).abs() * 2).clamp(0.0, 1.0);
    canvas.drawCircle(
      Offset(x, y),
      2.6,
      Paint()..color = AppColors.signal.withValues(alpha: alpha),
    );
  }

  @override
  bool shouldRepaint(_ConnectorPainter oldDelegate) =>
      oldDelegate.pulse != pulse;
}
