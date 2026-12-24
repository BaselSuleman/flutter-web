import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_motion.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import 'custom_header_btn.dart';

/// Desktop navigation: a blurred pill of section links with a highlight that
/// slides to the active section as the page scrolls. "Home" is reached through
/// the brand mark, so the pill starts at the second section.
class HorizontalHeaders extends StatelessWidget {
  const HorizontalHeaders({super.key});

  static const double _itemWidth = 104;
  static const double _itemHeight = 42;

  @override
  Widget build(BuildContext context) {
    // Everything except Home.
    final int count = AppBarHeaders.values.length - 1;

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final int active = context.read<HomeBloc>().appBarHeaderIndex;
        final bool hasActive = active > 0;
        // Keep the highlight where it was while it fades out on "Home".
        final double x = hasActive ? -1 + 2 * (active - 1) / (count - 1) : -1;

        return ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0x99101017),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.border),
              ),
              child: SizedBox(
                width: _itemWidth * count,
                height: _itemHeight,
                child: Stack(
                  children: [
                    AnimatedAlign(
                      alignment: Alignment(x, 0),
                      duration: AppMotion.slow,
                      curve: AppMotion.out,
                      child: AnimatedOpacity(
                        opacity: hasActive ? 1 : 0,
                        duration: AppMotion.base,
                        child: Container(
                          width: _itemWidth,
                          height: _itemHeight,
                          decoration: BoxDecoration(
                            color: AppColors.glassStrong,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: AppColors.borderStrong),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        for (var i = 1; i <= count; i++)
                          SizedBox(
                            width: _itemWidth,
                            height: _itemHeight,
                            child: CustomHeaderBtn(headerIndex: i),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
