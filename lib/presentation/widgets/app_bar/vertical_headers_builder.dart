import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_motion.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import 'vertical_headers.dart';

/// Full-screen navigation overlay for compact layouts. Fades in over the page
/// while its links stagger into place; closes itself if the window grows to
/// the desktop layout, where the pill navigation takes over.
class VerticalHeadersBuilder extends StatefulWidget {
  const VerticalHeadersBuilder({super.key});

  @override
  State<VerticalHeadersBuilder> createState() => _VerticalHeadersBuilderState();
}

class _VerticalHeadersBuilderState extends State<VerticalHeadersBuilder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ac = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    reverseDuration: AppMotion.base,
  );

  bool _isOpen(BuildContext context) =>
      context.read<HomeBloc>().appBarHeaderAxis == AppBarHeadersAxis.vertical;

  void _sync(bool open) {
    if (context.reduceMotion) {
      _ac.value = open ? 1 : 0;
    } else if (open) {
      _ac.forward();
    } else {
      _ac.reverse();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.isDesktop && _isOpen(context)) {
      context
          .read<HomeBloc>()
          .add(ChangeAppBarHeadersAxis(AppBarHeadersAxis.horizontal));
    }
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listenWhen: (previous, current) => current is AppBarHeadersAxisChanged,
      listener: (context, state) => _sync(_isOpen(context)),
      child: Positioned.fill(
        child: AnimatedBuilder(
          animation: _ac,
          builder: (context, child) {
            if (_ac.isDismissed) return const SizedBox.shrink();
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: _ac,
                curve: const Interval(0, 0.35, curve: Curves.easeOut),
              ),
              child: child,
            );
          },
          child: ColoredBox(
            color: AppColors.scaffoldColor,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                context.hPadding,
                AppConstants.appBarHeight + 28,
                context.hPadding,
                36,
              ),
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: VerticalHeaders(animation: _ac),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
