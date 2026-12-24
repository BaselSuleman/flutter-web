import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_motion.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/utils/app_styles.dart';
import '../../../core/utils/link_opener.dart';
import '../../../core/utils/social_links.dart';
import '../../../core/widgets/custom_button.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import 'custom_header_btn.dart';

/// Contents of the full-screen mobile menu: large section links that slide in
/// one after another as [animation] runs, then the CV button and email.
class VerticalHeaders extends StatelessWidget {
  const VerticalHeaders({super.key, required this.animation});

  /// 0 (closed) → 1 (fully open).
  final Animation<double> animation;

  Widget _staggered(int position, Widget child) {
    final start = (0.12 + position * 0.07).clamp(0.0, 0.7);
    final curve = CurvedAnimation(
      parent: animation,
      curve: Interval(start, 1, curve: AppMotion.out),
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.45),
          end: Offset.zero,
        ).animate(curve),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const count = AppBarHeaders.values;
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _staggered(0, Text('MENU', style: AppStyles.label)),
            const SizedBox(height: 12),
            for (var i = 0; i < count.length; i++)
              _staggered(
                i + 1,
                DecoratedBox(
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AppColors.border),
                    ),
                  ),
                  child: CustomHeaderBtn(headerIndex: i, large: true),
                ),
              ),
            const SizedBox(height: 32),
            _staggered(
              count.length + 1,
              CustomButton(
                label: AppStrings.downloadCv,
                icon: Icons.south_rounded,
                backgroundColor: AppColors.textPrimary,
                width: double.infinity,
                magnetic: false,
                onPressed: () {
                  context.read<HomeBloc>().add(
                        ChangeAppBarHeadersAxis(AppBarHeadersAxis.horizontal),
                      );
                  LinkOpener.open('Download CV', AppStrings.cvUrl);
                },
              ),
            ),
            const SizedBox(height: 20),
            _staggered(
              count.length + 2,
              Text(
                SocialLinks.gmail,
                textAlign: TextAlign.center,
                style: AppStyles.s14,
              ),
            ),
          ],
        );
      },
    );
  }
}
