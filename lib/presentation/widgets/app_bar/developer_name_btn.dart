import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_motion.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../blocs/home_bloc/home_bloc.dart';

/// Brand mark: the "BS" monogram plus the name where there is room for it.
/// Takes the visitor back to the top of the page.
class DeveloperNameBtn extends StatelessWidget {
  const DeveloperNameBtn({super.key});

  @override
  Widget build(BuildContext context) {
    // Between tablet and ~1240px the centered nav pill needs the room.
    final double w = context.width;
    final bool showName = w >= 1240 || (w >= 350 && w < Breakpoints.tablet);

    return HoverBuilder(
      semanticLabel: '${AppStrings.developerName} — back to top',
      onTap: () {
        final bloc = context.read<HomeBloc>();
        if (bloc.appBarHeaderAxis == AppBarHeadersAxis.vertical) {
          bloc.add(ChangeAppBarHeadersAxis(AppBarHeadersAxis.horizontal));
        }
        bloc.add(ChangeAppBarHeadersIndex(AppBarHeaders.home.index));
      },
      builder: (context, hovered) {
        return ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedRotation(
                turns: hovered ? -0.02 : 0,
                duration: AppMotion.slow,
                curve: AppMotion.out,
                child: AnimatedContainer(
                  duration: AppMotion.base,
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    borderRadius: BorderRadius.circular(13),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryColor
                            .withValues(alpha: hovered ? 0.6 : 0.28),
                        blurRadius: hovered ? 24 : 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Text(
                    AppStrings.monogram,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      letterSpacing: 0.4,
                      height: 1,
                    ),
                  ),
                ),
              ),
              if (showName) ...[
                const SizedBox(width: 12),
                Text(
                  AppStrings.developerName,
                  style: AppStyles.s16.copyWith(fontSize: 15.5),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
