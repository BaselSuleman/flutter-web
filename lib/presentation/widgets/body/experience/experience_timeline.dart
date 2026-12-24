import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_linked.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../data/models/experience_item.dart';

/// Work history on a rail that fills with the brand gradient as the visitor
/// scrolls through it; each role's node lights up when the fill reaches it.
///
/// Desktop: period and location in a left column, rail, then the role.
/// Tablet / mobile: rail on the left edge with everything stacked beside it.
class ExperienceTimeline extends StatelessWidget {
  const ExperienceTimeline({super.key});

  /// The line across the viewport that the fill tracks (55% down).
  static const double _anchor = 0.55;

  @override
  Widget build(BuildContext context) {
    const experiences = AppConstants.experiences;
    final bool desktop = context.isDesktop;
    final double metaWidth = desktop ? context.fluid(180, 260) : 0;
    const double railWidth = 18;

    return Stack(
      children: [
        // Rail: a hairline track with the scroll-driven fill on top.
        Positioned(
          left: metaWidth + railWidth / 2 - 0.5,
          top: 10,
          bottom: 0,
          child: SizedBox(
            width: 1,
            child: ScrollLinked(
              builder: (context, geometry, _) {
                return Stack(
                  children: [
                    const Positioned.fill(
                      child: ColoredBox(color: AppColors.border),
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: FractionallySizedBox(
                        heightFactor: context.reduceMotion
                            ? 1
                            : geometry.filledAt(_anchor),
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.primaryLightAccent,
                                AppColors.primaryColor,
                              ],
                            ),
                          ),
                          child: SizedBox.expand(),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < experiences.length; i++)
              _TimelineItem(
                experience: experiences[i],
                metaWidth: metaWidth,
                railWidth: railWidth,
                isLast: i == experiences.length - 1,
              ),
          ],
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.experience,
    required this.metaWidth,
    required this.railWidth,
    required this.isLast,
  });

  final ExperienceItemData experience;
  final double metaWidth;
  final double railWidth;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final bool desktop = context.isDesktop;

    final meta = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          experience.period.toUpperCase(),
          style: AppStyles.label.copyWith(color: AppColors.signal),
        ),
        const SizedBox(height: 6),
        Text(experience.location, style: AppStyles.s14),
      ],
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!desktop) ...[meta, const SizedBox(height: 14)],
        Text(
          experience.role,
          style: AppStyles.heading(context.fluid(22, 32)),
        ),
        const SizedBox(height: 6),
        Text(
          experience.company,
          style: AppStyles.s17.copyWith(
            color: AppColors.primaryLightAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 20),
        for (final highlight in experience.highlights)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 11, right: 14),
                  child: Container(
                    width: 12,
                    height: 1.5,
                    color: AppColors.primaryLightAccent,
                  ),
                ),
                Expanded(
                  child: Text(
                    highlight,
                    style: AppStyles.s17.copyWith(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : (desktop ? 64 : 48)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (desktop)
            SizedBox(
              width: metaWidth,
              child: Padding(
                padding: const EdgeInsets.only(right: 28, top: 4),
                child: RevealOnScroll(
                  offset: const Offset(-24, 0),
                  child: meta,
                ),
              ),
            ),
          SizedBox(
            width: railWidth,
            child: const Padding(
              padding: EdgeInsets.only(top: 6),
              child: _Node(),
            ),
          ),
          SizedBox(width: desktop ? 40 : 20),
          Expanded(
            child: RevealOnScroll(
              offset: const Offset(24, 0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Timeline node. Hollow until the rail's fill line reaches it, then it fills
/// with the brand color and glows.
class _Node extends StatelessWidget {
  const _Node();

  @override
  Widget build(BuildContext context) {
    return ScrollLinked(
      builder: (context, geometry, _) {
        final bool reached = context.reduceMotion ||
            geometry.top <= geometry.viewport * ExperienceTimeline._anchor;
        return Center(
          child: AnimatedContainer(
            duration: AppMotion.slow,
            curve: AppMotion.out,
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: reached ? AppColors.primaryColor : AppColors.scaffoldColor,
              border: Border.all(
                color: reached
                    ? AppColors.primaryLightAccent
                    : AppColors.borderStrong,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor
                      .withValues(alpha: reached ? 0.7 : 0),
                  blurRadius: 16,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
