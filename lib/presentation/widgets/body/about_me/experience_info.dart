import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/hover_builder.dart';

class ExperienceInfo extends StatelessWidget {
  const ExperienceInfo({super.key});

  static const List<_Stat> _stats = [
    _Stat(value: AppStrings.numOfExperience, label: 'Years\nExperience'),
    _Stat(value: '13+', label: 'Apps\nShipped'),
    _Stat(value: '3', label: 'Companies\nWorldwide'),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isMobile = context.width < DeviceType.mobile.getMaxWidth();
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: _stats
          .map((s) => SizedBox(
                width: isMobile ? double.infinity : 200,
                child: _StatCard(stat: s),
              ))
          .toList(),
    );
  }
}

class _Stat {
  const _Stat({required this.value, required this.label});
  final String value;
  final String label;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});
  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
          decoration: BoxDecoration(
            color: hovered ? AppColors.glassStrong : AppColors.glass,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: hovered ? AppColors.primaryColor.withOpacity(0.45) : AppColors.border,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ShaderMask(
                shaderCallback: (b) =>
                    AppColors.brandGradient.createShader(b),
                child: Text(
                  stat.value,
                  style: AppStyles.s32.copyWith(
                    fontSize: 44,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Text(
                stat.label,
                style: AppStyles.s14.copyWith(
                  color: AppColors.lightColor,
                  fontWeight: FontWeight.w600,
                  height: 1.25,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
