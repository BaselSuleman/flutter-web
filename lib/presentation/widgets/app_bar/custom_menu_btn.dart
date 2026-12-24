import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_motion.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../blocs/home_bloc/home_bloc.dart';

/// Menu toggle for compact layouts: two bars that fold into a cross while the
/// full-screen menu is open.
class CustomMenuBtn extends StatelessWidget {
  const CustomMenuBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final bloc = context.read<HomeBloc>();
        final bool open = bloc.appBarHeaderAxis == AppBarHeadersAxis.vertical;

        return HoverBuilder(
          semanticLabel: open ? 'Close menu' : 'Open menu',
          onTap: () => bloc.add(
            ChangeAppBarHeadersAxis(
              open ? AppBarHeadersAxis.horizontal : AppBarHeadersAxis.vertical,
            ),
          ),
          builder: (context, hovered) {
            return AnimatedContainer(
              duration: AppMotion.base,
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hovered || open
                    ? AppColors.glassStrong
                    : const Color(0x99101017),
                border: Border.all(
                  color: open ? AppColors.borderStrong : AppColors.border,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _bar(open: open, up: true),
                  _bar(open: open, up: false),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _bar({required bool open, required bool up}) {
    return AnimatedSlide(
      duration: AppMotion.slow,
      curve: AppMotion.out,
      offset: open ? Offset.zero : Offset(0, up ? -2.2 : 2.2),
      child: AnimatedRotation(
        duration: AppMotion.slow,
        curve: AppMotion.out,
        turns: open ? (up ? 0.125 : -0.125) : 0,
        child: Container(
          width: 18,
          height: 1.6,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}
