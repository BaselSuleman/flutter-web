import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:universal_html/html.dart' as html;

import '../../../../core/services/firebase_service.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extensions.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../blocs/home_bloc/home_bloc.dart';

class IntoActions extends StatelessWidget {
  const IntoActions({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = context.width < DeviceType.ipad.getMaxWidth();
    return Wrap(
      spacing: 16,
      runSpacing: 14,
      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
      children: [
        CustomButton(
          label: AppStrings.viewProjects,
          icon: Icons.arrow_forward_rounded,
          backgroundColor: AppColors.primaryColor,
          width: 196,
          onPressed: () {
            context.read<HomeBloc>().add(ChangeAppBarHeadersIndex(2));
          },
        ),
        CustomButton(
          label: AppStrings.contactMe,
          icon: Icons.alternate_email_rounded,
          borderColor: AppColors.border,
          width: 176,
          onPressed: () {
            context.read<HomeBloc>().add(ChangeAppBarHeadersIndex(3));
          },
        ),
        CustomButton(
          label: AppStrings.downloadCv,
          icon: Icons.download_rounded,
          borderColor: AppColors.border,
          width: 184,
          onPressed: () {
            FirebaseService.instance.logLinkClick('Download CV', AppStrings.cvUrl);
            html.window.open(AppStrings.cvUrl, '_blank');
          },
        ),
      ],
    );
  }
}
