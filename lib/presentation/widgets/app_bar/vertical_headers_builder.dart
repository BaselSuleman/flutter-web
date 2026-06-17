import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_enums.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import 'vertical_headers.dart';

class VerticalHeadersBuilder extends StatelessWidget {
  const VerticalHeadersBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        final bool isOpen = context.read<HomeBloc>().appBarHeaderAxis ==
            AppBarHeadersAxis.vertical;
        return Positioned.fill(
          child: IgnorePointer(
            ignoring: !isOpen,
            child: AnimatedOpacity(
              opacity: isOpen ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.scaffoldColor.withOpacity(0.98),
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.primaryColor.withOpacity(0.2),
                        ),
                      ),
                    ),
                    padding: const EdgeInsets.only(
                      top: AppConstants.appBarHeight,
                      bottom: 12,
                    ),
                    child: const VerticalHeaders(),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => context.read<HomeBloc>().add(
                            ChangeAppBarHeadersAxis(
                              AppBarHeadersAxis.horizontal,
                            ),
                          ),
                      child: Container(
                        color: Colors.black.withOpacity(0.6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
