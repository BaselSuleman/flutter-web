import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../core/widgets/spotlight_card.dart';
import '../../../../data/models/skill_group.dart';
import '../../common/staggered_wrap.dart';
import '../../common/tag_chip.dart';

/// Skills as a bento grid of categories instead of progress bars. Tiles share
/// one "torch" hover effect, and each tile's skills pop in when it appears.
///
/// Desktop: 7/5 split on top, three equal tiles below.
/// Tablet: one wide tile, then two rows of two. Mobile: a single column.
class SkillsBento extends StatelessWidget {
  const SkillsBento({super.key});

  static const double _gap = 16;

  @override
  Widget build(BuildContext context) {
    const groups = AppConstants.skillGroups;
    final tiles = [
      for (var i = 0; i < groups.length; i++)
        RevealOnScroll(
          delay: RevealOnScroll.staggered(i % 3),
          child: _SkillTile(group: groups[i], index: i),
        ),
    ];

    if (context.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i != 0) const SizedBox(height: _gap),
            tiles[i],
          ],
        ],
      );
    }

    if (context.isDesktop) {
      return Column(
        children: [
          _row([tiles[0], tiles[1]], flex: const [7, 5]),
          const SizedBox(height: _gap),
          _row([tiles[2], tiles[3], tiles[4]]),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        tiles[0],
        const SizedBox(height: _gap),
        _row([tiles[1], tiles[2]]),
        const SizedBox(height: _gap),
        _row([tiles[3], tiles[4]]),
      ],
    );
  }

  /// A row of equal-height tiles.
  Widget _row(List<Widget> tiles, {List<int>? flex}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i != 0) const SizedBox(width: _gap),
            Expanded(flex: flex == null ? 1 : flex[i], child: tiles[i]),
          ],
        ],
      ),
    );
  }
}

class _SkillTile extends StatelessWidget {
  const _SkillTile({required this.group, required this.index});

  final SkillGroup group;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SpotlightCard(
      padding: EdgeInsets.all(context.isMobile ? 22 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppColors.primaryColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  group.icon,
                  size: 22,
                  color: AppColors.primaryLightAccent,
                ),
              ),
              const Spacer(),
              Text(
                (index + 1).toString().padLeft(2, '0'),
                style: AppStyles.label.copyWith(color: AppColors.signal),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Text(group.title, style: AppStyles.s24),
          const SizedBox(height: 8),
          Text(group.summary, style: AppStyles.s14),
          const SizedBox(height: 22),
          StaggeredWrap(
            delay: const Duration(milliseconds: 250),
            children: [for (final s in group.skills) TagChip(label: s)],
          ),
        ],
      ),
    );
  }
}
