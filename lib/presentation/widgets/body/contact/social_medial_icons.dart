import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:universal_html/html.dart' as html;
import 'package:portfolio/core/services/firebase_service.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/social_links.dart';
import '../../../../core/widgets/hover_builder.dart';

class SocialMediaIcons extends StatelessWidget {
  const SocialMediaIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        SocialMediaIconBtn(
            icon: FontAwesomeIcons.facebookF,
            link: SocialLinks.facebook,
            label: 'Facebook'),
        SocialMediaIconBtn(
            icon: FontAwesomeIcons.instagram,
            link: SocialLinks.instagram,
            label: 'Instagram'),
        SocialMediaIconBtn(
            icon: FontAwesomeIcons.linkedinIn,
            link: SocialLinks.linkedin,
            label: 'LinkedIn'),
      ],
    );
  }
}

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
      child: Semantics(
        button: true,
        label: label,
        child: _buildButton(),
      ),
    );
  }

  Widget _buildButton() {
    return HoverBuilder(
      onTap: () {
        FirebaseService.instance.logLinkClick(link ?? 'Unknown Link', link ?? '');
        if (link != null) html.window.open(link!, '_blank');
      },
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: 48,
          height: 48,
          transform: hovered
              ? (Matrix4.identity()..translate(0.0, -3.0))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            gradient: hovered ? AppColors.brandGradient : null,
            color: hovered ? null : AppColors.glass,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: hovered
                  ? AppColors.primaryColor.withOpacity(0.6)
                  : AppColors.border,
            ),
          ),
          child: Icon(
            icon,
            color: hovered ? AppColors.white : AppColors.primaryLightAccent,
            size: 20,
          ),
        );
      },
    );
  }
}

/// Tappable contact row (email / phone) with a leading icon tile.
class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.label,
    required this.onTap,
    this.materialIcon,
    this.svgIcon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? materialIcon;
  final String? svgIcon;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: onTap,
      builder: (context, hovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: hovered ? AppColors.glassStrong : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: hovered ? AppColors.primaryColor.withOpacity(0.4) : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: svgIcon != null
                    ? SvgPicture.asset(svgIcon!, width: 22, height: 22)
                    : Icon(materialIcon,
                        color: AppColors.primaryLightAccent, size: 20),
              ),
              const SizedBox(width: 14),
              Text(
                label,
                style: AppStyles.s16.copyWith(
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

class EmailBtn extends StatelessWidget {
  const EmailBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return _ContactRow(
      label: SocialLinks.gmail,
      materialIcon: Icons.email_outlined,
      onTap: () {
        const mailto = 'mailto:${SocialLinks.gmail}';
        FirebaseService.instance.logLinkClick('Email', mailto);
        html.window.open(mailto, '_self');
      },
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
      svgIcon: icon,
      onTap: () {
        final tel = 'tel:${phone.replaceAll(' ', '')}';
        FirebaseService.instance.logLinkClick('Phone: $phone', tel);
        html.window.open(tel, '_self');
      },
    );
  }
}
