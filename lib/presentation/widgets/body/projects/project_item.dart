import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/hover_builder.dart';
import '../../../../data/models/project.dart';
import 'project_actions.dart';
import 'project_image.dart';

/// Opaque card surface so the image strip's right-edge fade matches exactly.
const Color _cardColor = Color(0xFF0F0F17);

class ProjectItem extends StatelessWidget {
  const ProjectItem({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final bool isCompact = context.width < DeviceType.ipad.getMaxWidth();

    final description = Text(
      project.description,
      style: AppStyles.s14.copyWith(color: AppColors.lowPriority, height: 1.55),
      maxLines: isCompact ? null : 4,
      overflow: isCompact ? null : TextOverflow.ellipsis,
    );

    return HoverBuilder(
      cursor: SystemMouseCursors.basic,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOut,
          transform: hovered
              ? (Matrix4.identity()..translate(0.0, -8.0))
              : Matrix4.identity(),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: _cardColor,
            border: Border.all(
              color: hovered
                  ? AppColors.primaryColor.withOpacity(0.5)
                  : AppColors.border,
            ),
            boxShadow: [
              BoxShadow(
                color: hovered
                    ? AppColors.primaryColor.withOpacity(0.28)
                    : Colors.black.withOpacity(0.25),
                blurRadius: hovered ? 34 : 18,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ImageStrip(project: project),
              const SizedBox(height: 22),
              Text(
                project.name,
                style: AppStyles.s24
                    .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              _PlatformBadges(project: project),
              const SizedBox(height: 14),
              isCompact ? description : Expanded(child: description),
              const SizedBox(height: 18),
              ProjectActions(project: project),
            ],
          ),
        );
      },
    );
  }
}

class _ImageStrip extends StatelessWidget {
  const _ImageStrip({required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 224,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: project.imageUrl
                    .map(
                      (url) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: SizedBox(
                          width: 150,
                          child: ProjectImage(imageUrl: url),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          // Right-edge fade hinting more screenshots
          Positioned(
            top: 0,
            bottom: 0,
            right: 0,
            width: 44,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Color(0x000F0F17), _cardColor],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlatformBadges extends StatelessWidget {
  const _PlatformBadges({required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final badges = <_BadgeData>[
      if (project.appStore != null)
        const _BadgeData(Icons.apple, 'iOS'),
      if (project.googlePlay != null)
        const _BadgeData(Icons.android, 'Android'),
      if (project.previewLink != null)
        const _BadgeData(Icons.language_rounded, 'Web'),
      if (project.githubRepoLink != null)
        const _BadgeData(Icons.code_rounded, 'Source'),
    ];
    if (badges.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: badges
          .map(
            (b) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.glass,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(b.icon, size: 13, color: AppColors.primaryLightAccent),
                  const SizedBox(width: 6),
                  Text(
                    b.label,
                    style: AppStyles.s14.copyWith(
                      fontSize: 12,
                      color: AppColors.lightColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _BadgeData {
  const _BadgeData(this.icon, this.label);
  final IconData icon;
  final String label;
}
