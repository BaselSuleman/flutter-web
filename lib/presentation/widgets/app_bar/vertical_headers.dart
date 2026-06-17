import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:universal_html/html.dart' as html;

import '../../../core/services/firebase_service.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_strings.dart';
import '../../../core/widgets/custom_button.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import 'custom_header_btn.dart';

class VerticalHeaders extends StatelessWidget {
  const VerticalHeaders({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (context.width > DeviceType.smallScreenLaptop.getMaxWidth()) {
          return const SizedBox();
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ...List.generate(
                AppBarHeaders.values.length,
                (index) => Align(
                  alignment: Alignment.centerLeft,
                  child: CustomHeaderBtn(headerIndex: index),
                ),
              ),
              const SizedBox(height: 16),
              CustomButton(
                label: AppStrings.downloadCv,
                icon: Icons.download_rounded,
                backgroundColor: AppColors.primaryColor,
                width: double.infinity,
                onPressed: () {
                  context.read<HomeBloc>().add(
                        ChangeAppBarHeadersAxis(AppBarHeadersAxis.horizontal),
                      );
                  FirebaseService.instance
                      .logLinkClick('Download CV', AppStrings.cvUrl);
                  html.window.open(AppStrings.cvUrl, '_blank');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
