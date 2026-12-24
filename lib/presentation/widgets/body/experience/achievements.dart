import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/scroll_reveal.dart';
import '../../../../core/widgets/spotlight_card.dart';
import '../../../../data/models/experience_item.dart';
import '../../common/section_header.dart';

/// Outcomes from the work history shown as large statements, followed by
/// education and certificates.
class Achievements extends StatelessWidget {
  const Achievements({super.key});

  @override
  Widget build(BuildContext context) {
    const items = AppConstants.achievements;
    final bool mobile = context.isMobile;

    final cells = [
      for (var i = 0; i < items.length; i++)
        RevealOnScroll(
          delay: RevealOnScroll.staggered(i),
          child: _AchievementCell(achievement: items[i]),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const RevealOnScroll(
          offset: Offset(-16, 0),
          child: SectionLabel(label: AppStrings.achievementsTitle),
        ),
        const SizedBox(height: 28),
        if (mobile)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < cells.length; i++) ...[
                if (i != 0) const SizedBox(height: 28),
                cells[i],
              ],
            ],
          )
        else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < cells.length; i++) ...[
                if (i != 0) SizedBox(width: context.fluid(24, 56)),
                Expanded(child: cells[i]),
              ],
            ],
          ),
        SizedBox(height: mobile ? 48 : 72),
        const RevealOnScroll(child: _Credentials()),
      ],
    );
  }
}

class _AchievementCell extends StatelessWidget {
  const _AchievementCell({required this.achievement});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 22),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.borderStrong)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) =>
                AppColors.textGradient.createShader(bounds),
            child: Text(
              achievement.headline,
              style: AppStyles.display(context.fluid(36, 54)),
            ),
          ),
          const SizedBox(height: 12),
          Text(achievement.detail, style: AppStyles.s17.copyWith(fontSize: 16)),
          const SizedBox(height: 14),
          Text(achievement.source.toUpperCase(), style: AppStyles.label),
        ],
      ),
    );
  }
}

class _Credentials extends StatelessWidget {
  const _Credentials();

  @override
  Widget build(BuildContext context) {
    final education = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('EDUCATION', style: AppStyles.label),
        const SizedBox(height: 14),
        Text(AppConstants.education, style: AppStyles.s24),
        const SizedBox(height: 8),
        Text(AppConstants.educationMeta, style: AppStyles.s14),
      ],
    );

    final certificates = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('CERTIFICATES', style: AppStyles.label),
        const SizedBox(height: 14),
        for (final certificate in AppConstants.certificates)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 3, right: 12),
                  child: Icon(
                    Icons.verified_outlined,
                    size: 18,
                    color: AppColors.signal,
                  ),
                ),
                Expanded(
                  child: Text(
                    certificate,
                    style: AppStyles.s17.copyWith(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return SpotlightCard(
      padding: EdgeInsets.all(context.isMobile ? 22 : 36),
      child: context.isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [education, const SizedBox(height: 32), certificates],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: education),
                const SizedBox(width: 48),
                Expanded(flex: 6, child: certificates),
              ],
            ),
    );
  }
}
