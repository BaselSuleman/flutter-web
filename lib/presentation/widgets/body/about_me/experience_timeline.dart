import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/hover_builder.dart';
import '../../../../core/widgets/scroll_reveal.dart';

class ExperienceItemData {
  final String company;
  final String role;
  final String period;
  final String location;
  final List<String> highlights;

  const ExperienceItemData({
    required this.company,
    required this.role,
    required this.period,
    required this.location,
    required this.highlights,
  });
}

class ExperienceTimeline extends StatelessWidget {
  const ExperienceTimeline({super.key});

  final List<ExperienceItemData> experiences = const [
    ExperienceItemData(
      company: 'Technolanes',
      role: 'Senior Flutter Developer',
      period: '2025 - present',
      location: 'Baghdad, Iraq (Remote, Part-time)',
      highlights: [
        'Worked remotely on 6+ mobile applications across different domains.',
        'Designed and developed high-performance Flutter apps with a focus on scalability and user experience.',
        'Integrated RESTful APIs and third-party services, including Stripe for secure payments.',
      ],
    ),
    ExperienceItemData(
      company: 'Nano Health Suite',
      role: 'Senior Flutter Developer',
      period: '2022 - 2025',
      location: 'Dubai, UAE',
      highlights: [
        'Designed and developed 3+ high-performance Flutter mobile applications focusing on scalability and UX.',
        'Integrated RESTful APIs and multiple third-party services including Stripe for secure digital payments.',
        'Performed comprehensive testing and debugging, reducing production issues and crashes by up to 20%.',
      ],
    ),
    ExperienceItemData(
      company: 'BigBang',
      role: 'Flutter Developer',
      period: '2019 - 2022',
      location: 'Damascus, Syria',
      highlights: [
        'Led the design and development of 3–4 Flutter mobile applications across healthcare, e-commerce, and service domains.',
        'Applied advanced state management (Bloc, Provider, GetX) to efficiently manage complex application states.',
        'Conducted regular code reviews, enforced coding standards, and mentored junior developers.',
      ],
    ),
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
            Text('EXPERIENCE', style: AppStyles.eyebrow),
          ],
        ),
        const SizedBox(height: 14),
        Text('Work Experience', style: AppStyles.s32),
        const SizedBox(height: 36),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: experiences.length,
          itemBuilder: (context, index) {
            return ExperienceTimelineItem(
              experience: experiences[index],
              isLast: index == experiences.length - 1,
              index: index,
            );
          },
        ),
      ],
    );
  }
}

class ExperienceTimelineItem extends StatelessWidget {
  const ExperienceTimelineItem({
    super.key,
    required this.experience,
    required this.isLast,
    required this.index,
  });

  final ExperienceItemData experience;
  final bool isLast;
  final int index;

  @override
  Widget build(BuildContext context) {
    final bool isCompact = context.width < DeviceType.ipad.getMaxWidth();
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline rail
          Column(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.brandGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryColor.withOpacity(0.5),
                      blurRadius: 14,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: AppColors.primaryColor.withOpacity(0.25),
                  ),
                ),
            ],
          ),
          SizedBox(width: isCompact ? 16 : 24),
          // Card
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 28),
              child: RevealOnScroll(
                delay: Duration(milliseconds: 120 * index),
                child: HoverBuilder(
                  cursor: SystemMouseCursors.basic,
                  builder: (context, hovered) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      transform: hovered
                          ? (Matrix4.identity()..translate(0.0, -4.0))
                          : Matrix4.identity(),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: hovered
                            ? AppColors.glassStrong
                            : AppColors.glass,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: hovered
                              ? AppColors.primaryColor.withOpacity(0.45)
                              : AppColors.border,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 14,
                            runSpacing: 10,
                            children: [
                              Text(
                                experience.role,
                                style: AppStyles.s24.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor
                                      .withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                      color: AppColors.primaryColor
                                          .withOpacity(0.3)),
                                ),
                                child: Text(
                                  experience.period,
                                  style: AppStyles.s14.copyWith(
                                    color: AppColors.primaryLightAccent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.business_rounded,
                                  size: 16, color: AppColors.primaryLightAccent),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${experience.company}  •  ${experience.location}',
                                  style: AppStyles.s14.copyWith(
                                    color: AppColors.lightColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          ...experience.highlights.map(
                            (h) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(top: 7, right: 12),
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: AppColors.brandGradient,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      h,
                                      style: AppStyles.s16.copyWith(
                                        color: AppColors.lowPriority,
                                        fontWeight: FontWeight.w400,
                                        height: 1.55,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
