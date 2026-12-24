import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/link_opener.dart';
import '../../../../core/utils/social_links.dart';
import '../../../../core/widgets/hover_builder.dart';
import '../../../../core/widgets/magnetic.dart';

class SocialMediaIcons extends StatelessWidget {
  const SocialMediaIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        SocialMediaIconBtn(
            icon: FontAwesomeIcons.linkedinIn,
            link: SocialLinks.linkedin,
            label: 'LinkedIn'),
        SocialMediaIconBtn(
            icon: FontAwesomeIcons.facebookF,
            link: SocialLinks.facebook,
            label: 'Facebook'),
        SocialMediaIconBtn(
            icon: FontAwesomeIcons.instagram,
            link: SocialLinks.instagram,
            label: 'Instagram'),
      ],
    );
  }
}

/// Round social link: magnetic, and inverts to a light fill under the pointer.
class SocialMediaIconBtn extends StatelessWidget {
  const SocialMediaIconBtn(
      {super.key, required this.icon, this.link, this.label});

  final IconData icon;
  final String? link;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label ?? '',
      child: Magnetic(
        child: HoverBuilder(
          semanticLabel: label,
          onTap: () {
            if (link != null) LinkOpener.open(label ?? link!, link!);
          },
          builder: (context, hovered) {
            return AnimatedContainer(
              duration: AppMotion.base,
              curve: AppMotion.out,
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hovered ? AppColors.textPrimary : AppColors.glass,
                border: Border.all(
                  color: hovered ? AppColors.textPrimary : AppColors.borderStrong,
                ),
              ),
              child: Icon(
                icon,
                color: hovered ? AppColors.scaffoldColor : AppColors.textPrimary,
                size: 19,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Tappable contact line (email / phone) in a ruled list: a leading icon, the
/// value, and an arrow that slides in on hover.
class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.label,
    required this.onTap,
    required this.semanticLabel,
    this.materialIcon,
    this.svgIcon,
  });

  final String label;
  final String semanticLabel;
  final VoidCallback onTap;
  final IconData? materialIcon;
  final String? svgIcon;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: onTap,
      semanticLabel: semanticLabel,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: AppMotion.base,
          curve: AppMotion.out,
          padding: EdgeInsets.only(
            top: 16,
            bottom: 16,
            left: hovered ? 8 : 0,
          ),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: hovered
                    ? AppColors.primaryLightAccent.withValues(alpha: 0.7)
                    : AppColors.border,
              ),
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 26,
                child: svgIcon != null
                    ? SvgPicture.asset(svgIcon!, width: 22, height: 22)
                    : Icon(
                        materialIcon,
                        color: AppColors.primaryLightAccent,
                        size: 20,
                      ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    style: AppStyles.s18.copyWith(
                      color:
                          hovered ? AppColors.white : AppColors.textPrimary,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              AnimatedSlide(
                duration: AppMotion.base,
                curve: AppMotion.out,
                offset: hovered ? Offset.zero : const Offset(-0.3, 0.3),
                child: AnimatedOpacity(
                  duration: AppMotion.base,
                  opacity: hovered ? 1 : 0.35,
                  child: const Icon(
                    Icons.arrow_outward_rounded,
                    size: 20,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class EmailBtn extends StatelessWidget {
  const EmailBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return _ContactRow(
      label: SocialLinks.gmail,
      semanticLabel: 'Email ${SocialLinks.gmail}',
      materialIcon: Icons.mail_outline_rounded,
      onTap: () => LinkOpener.open(
        'Email',
        'mailto:${SocialLinks.gmail}',
        sameTab: true,
      ),
    );
  }
}

class MobileIconBtn extends StatelessWidget {
  const MobileIconBtn({super.key, required this.icon, required this.phone});

  final String icon;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return _ContactRow(
      label: phone,
      semanticLabel: 'Call $phone',
      svgIcon: icon,
      onTap: () => LinkOpener.open(
        'Phone: $phone',
        'tel:${phone.replaceAll(' ', '')}',
        sameTab: true,
      ),
    );
  }
}
