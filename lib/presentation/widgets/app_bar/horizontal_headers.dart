import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:universal_html/html.dart' as html;

import '../../../core/services/firebase_service.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import 'custom_header_btn.dart';

class HorizontalHeaders extends StatelessWidget {
  const HorizontalHeaders({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Row(
          children: [
            ...List.generate(
              AppBarHeaders.values.length,
              (index) => CustomHeaderBtn(headerIndex: index),
            ),
            const SizedBox(width: 16),
            CustomButton(
              label: AppStrings.downloadCv,
              icon: Icons.download_rounded,
              borderColor: AppColors.border,
              height: 44,
              width: 168,
              onPressed: () {
                FirebaseService.instance
                    .logLinkClick('Download CV', AppStrings.cvUrl);
                html.window.open(AppStrings.cvUrl, '_blank');
              },
            ),
          ],
        );
      },
    );
  }
}
