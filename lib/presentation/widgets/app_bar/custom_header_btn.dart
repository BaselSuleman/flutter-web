import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_motion.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/widgets/hover_builder.dart';
import '../../blocs/home_bloc/home_bloc.dart';

/// A link to one page section. Compact inside the desktop pill; [large] in the
/// full-screen mobile menu, where it shows its index and an arrow.
class CustomHeaderBtn extends StatelessWidget {
  const CustomHeaderBtn({
    super.key,
    required this.headerIndex,
    this.large = false,
  });

  final int headerIndex;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    final bool isActive = bloc.appBarHeaderIndex == headerIndex;
    final String label = AppBarHeaders.values[headerIndex].getString();

    return HoverBuilder(
      semanticLabel: label,
      onTap: () {
        if (bloc.appBarHeaderAxis == AppBarHeadersAxis.vertical) {
          bloc.add(ChangeAppBarHeadersAxis(AppBarHeadersAxis.horizontal));
        }
        bloc.add(ChangeAppBarHeadersIndex(headerIndex));
      },
      builder: (context, hovered) {
        final bool lit = isActive || hovered;
        return ExcludeSemantics(
          child: large ? _large(label, lit, hovered) : _compact(label, lit),
        );
      },
    );
  }

  Widget _compact(String label, bool lit) {
    return Center(
      child: AnimatedDefaultTextStyle(
        duration: AppMotion.base,
        style: AppStyles.s14.copyWith(
          fontFamily: 'Poppins',
          fontSize: 13.5,
          height: 1.2,
          color: lit ? AppColors.white : AppColors.lightColor,
        ),
        child: Text(label, maxLines: 1),
      ),
    );
  }

  Widget _large(String label, bool lit, bool hovered) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 44,
            child: Text(
              (headerIndex + 1).toString().padLeft(2, '0'),
              style: AppStyles.label.copyWith(
                color: lit ? AppColors.signal : AppColors.lowPriority,
              ),
            ),
          ),
          Expanded(
            child: AnimatedDefaultTextStyle(
              duration: AppMotion.base,
              style: AppStyles.heading(34).copyWith(
                fontFamily: 'Poppins',
                color: lit ? AppColors.white : AppColors.lowPriority,
              ),
              child: Text(label),
            ),
          ),
          AnimatedSlide(
            duration: AppMotion.base,
            curve: AppMotion.out,
            offset: lit ? Offset.zero : const Offset(-0.4, 0),
            child: AnimatedOpacity(
              duration: AppMotion.base,
              opacity: lit ? 1 : 0,
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.primaryLightAccent,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
