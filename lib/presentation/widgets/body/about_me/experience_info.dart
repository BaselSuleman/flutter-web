import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/animated_counter.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../data/models/experience_item.dart';

/// Headline numbers as a ruled strip: each figure counts up when it scrolls
/// into view. Three columns from tablet up, stacked rows on mobile.
class ExperienceInfo extends StatelessWidget {
  const ExperienceInfo({super.key});

  @override
  Widget build(BuildContext context) {
    const stats = AppConstants.stats;
    final bool mobile = context.isMobile;

    final cells = [
      for (var i = 0; i < stats.length; i++)
        RevealOnScroll(
          delay: RevealOnScroll.staggered(i),
          child: _StatCell(
            stat: stats[i],
            divider: i != 0,
            horizontal: !mobile,
          ),
        ),
    ];

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: AppColors.border),
        ),
      ),
      child: mobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: cells,
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [for (final cell in cells) Expanded(child: cell)],
              ),
            ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.stat,
    required this.divider,
    required this.horizontal,
  });

  final Stat stat;

  /// Whether to draw a rule between this cell and the previous one.
  final bool divider;

  /// Cells sit side by side (rule on the left) or stacked (rule on top).
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final double size = context.fluid(64, 112);
    const side = BorderSide(color: AppColors.border);

    // Beside the number when the cell is wide enough (stacked mobile rows and
    // large desktops); underneath it in the narrower three-column layouts.
    final bool inline = !horizontal || context.width >= 1360;
    final counter = AnimatedCounter(
      value: stat.value,
      style: AppStyles.display(size),
      suffixStyle: AppStyles.display(size).copyWith(color: AppColors.signal),
    );
    final label = Text(
      inline
          ? stat.label.toUpperCase()
          : stat.label.replaceAll('\n', ' ').toUpperCase(),
      style: AppStyles.label,
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal ? context.fluid(20, 44) : 0,
        vertical: horizontal ? 40 : 26,
      ),
      decoration: BoxDecoration(
        border: !divider
            ? null
            : (horizontal ? const Border(left: side) : const Border(top: side)),
      ),
      child: inline
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                counter,
                const SizedBox(width: 16),
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: size * 0.12),
                    child: label,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [counter, const SizedBox(height: 10), label],
            ),
    );
  }
}
