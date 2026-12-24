import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/link_opener.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../blocs/home_bloc/home_bloc.dart';

class IntroActions extends StatelessWidget {
  const IntroActions({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    return Wrap(
      spacing: 14,
      runSpacing: 14,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        CustomButton(
          label: AppStrings.viewProjects,
          icon: Icons.arrow_forward_rounded,
          backgroundColor: AppColors.textPrimary,
          onPressed: () => bloc.add(
            ChangeAppBarHeadersIndex(AppBarHeaders.projects.index),
          ),
        ),
        CustomButton(
          label: AppStrings.contactMe,
          icon: Icons.arrow_outward_rounded,
          borderColor: AppColors.borderStrong,
          onPressed: () => bloc.add(
            ChangeAppBarHeadersIndex(AppBarHeaders.contact.index),
          ),
        ),
        CustomButton(
          label: AppStrings.downloadCv,
          icon: Icons.south_rounded,
          borderColor: AppColors.borderStrong,
          onPressed: () =>
              LinkOpener.open('Download CV', AppStrings.cvUrl),
        ),
      ],
    );
  }
}
