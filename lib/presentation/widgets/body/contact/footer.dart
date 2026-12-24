import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/scroll_linked.dart';
import '../../../blocs/home_bloc/home_bloc.dart';
import '../../common/content_frame.dart';

/// Page footer: the name as an oversized outlined wordmark that drifts up as
/// the page ends, then the copyright line and a way back to the top.
class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final bool mobile = context.isMobile;

    final copyright = Text(
      '© 2026 ${AppStrings.developerName} · ${AppStrings.footerNote}',
      style: AppStyles.s14,
    );
    final backToTop = CustomButton(
      label: AppStrings.backToTop,
      icon: Icons.north_rounded,
      borderColor: AppColors.borderStrong,
      height: 44,
      onPressed: () => context
          .read<HomeBloc>()
          .add(ChangeAppBarHeadersIndex(AppBarHeaders.home.index)),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(
          child: ClipRect(
            child: ContentFrame(
              child: Parallax(
                distance: -70,
                child: SizedBox(
                  width: double.infinity,
                  child: FittedBox(
                    fit: BoxFit.fitWidth,
                    child: Text(
                      AppStrings.developerName.toUpperCase(),
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 120,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -5,
                        height: 0.9,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1.1
                          ..color = const Color(0x38FFFFFF),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.border),
        ContentFrame(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: mobile ? 24 : 28),
            child: mobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      copyright,
                      const SizedBox(height: 18),
                      backToTop
                    ],
                  )
                : Row(
                    children: [
                      Expanded(child: copyright),
                      const SizedBox(width: 24),
                      backToTop,
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
