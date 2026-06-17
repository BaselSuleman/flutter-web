import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/hover_builder.dart';

class TechStack extends StatelessWidget {
  const TechStack({super.key});

  static const List<String> _skills = [
    'Flutter',
    'Dart',
    'Swift',
    'iOS / SwiftUI',
    'Firebase',
    'REST APIs',
    'Bloc & Provider',
    'Clean Architecture',
    'Stripe',
    'Agora',
    'CI / CD',
    'Figma',
    'Git',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 2,
              decoration: BoxDecoration(
                gradient: AppColors.brandGradientHorizontal,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text('TECH STACK', style: AppStyles.eyebrow),
          ],
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _skills.map((s) => _SkillChip(label: s)).toList(),
        ),
      ],
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: hovered ? AppColors.primaryColor.withOpacity(0.12) : AppColors.glass,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: hovered
                  ? AppColors.primaryColor.withOpacity(0.6)
                  : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.brandGradient,
                ),
              ),
              const SizedBox(width: 9),
              Text(
                label,
                style: AppStyles.s14.copyWith(
                  color: hovered ? AppColors.white : AppColors.lightColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
