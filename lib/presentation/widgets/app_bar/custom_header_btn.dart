import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../blocs/home_bloc/home_bloc.dart';

class CustomHeaderBtn extends StatelessWidget {
  const CustomHeaderBtn({super.key, required this.headerIndex});

  final int headerIndex;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    final bool isActive = bloc.appBarHeaderIndex == headerIndex;

    return HoverBuilder(
      onTap: () {
        if (bloc.appBarHeaderAxis == AppBarHeadersAxis.vertical) {
          bloc.add(ChangeAppBarHeadersAxis(AppBarHeadersAxis.horizontal));
        }
        bloc.add(ChangeAppBarHeadersIndex(headerIndex));
      },
      builder: (context, hovered) {
        final Color color = isActive || hovered
            ? AppColors.white
            : AppColors.lightColor.withOpacity(0.8);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
              child: Text(
                AppBarHeaders.values[headerIndex].getString(),
                style: AppStyles.s16.copyWith(color: color),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              height: 3,
              width: isActive ? 26 : (hovered ? 14 : 0),
              decoration: BoxDecoration(
                gradient: AppColors.brandGradientHorizontal,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        );
      },
    );
  }
}
