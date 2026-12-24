import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/link_opener.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/scroll_linked.dart';
import '../../../core/widgets/scroll_reveal.dart';
import '../common/content_frame.dart';
import 'custom_menu_btn.dart';
import 'developer_name_btn.dart';
import 'horizontal_headers.dart';

/// Floating top bar: brand mark on the left, a blurred pill of section links
/// in the center (desktop), and the CV button or menu toggle on the right.
/// The bar itself is transparent — only a soft scrim keeps it legible over
/// scrolling content — with a scroll-progress line along the very top.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Size get preferredSize => const Size.fromHeight(AppConstants.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final bool desktop = context.isDesktop;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Scrim: absent at the very top so the hero backdrop runs to the edge,
        // then fades in as content starts passing underneath the bar. It
        // extends a little below the bar so content dissolves before reaching
        // the controls instead of colliding with them.
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: -36,
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: scrollController,
              builder: (context, child) {
                final double offset =
                    scrollController.hasClients ? scrollController.offset : 0;
                return Opacity(
                  opacity: (offset / 140).clamp(0.0, 1.0),
                  child: child,
                );
              },
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0, 0.6, 1],
                    colors: [
                      AppColors.scaffoldColor,
                      Color(0xF507070B),
                      Color(0x0007070B),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: ContentFrame(
            child: RevealOnScroll(
              offset: const Offset(0, -18),
              delay: const Duration(milliseconds: 250),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: DeveloperNameBtn(),
                  ),
                  if (desktop) const HorizontalHeaders(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: desktop
                        ? CustomButton(
                            label: AppStrings.downloadCv,
                            icon: Icons.south_rounded,
                            borderColor: AppColors.borderStrong,
                            height: 44,
                            onPressed: () => LinkOpener.open(
                              'Download CV',
                              AppStrings.cvUrl,
                            ),
                          )
                        : const CustomMenuBtn(),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ScrollProgressBar(controller: scrollController),
        ),
      ],
    );
  }
}
