import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_constants.dart';
import '../../../core/utils/app_enums.dart';
import '../../../core/utils/app_extensions.dart';
import '../../../core/utils/app_motion.dart';
import '../../blocs/home_bloc/home_bloc.dart';
import '../app_bar/vertical_headers_builder.dart';
import '../common/content_frame.dart';
import 'about_me/about_me_section.dart';
import 'contact/contact_section.dart';
import 'experience/experience_section.dart';
import 'expertise/expertise_section.dart';
import 'intro/intro_section.dart';
import 'intro/tech_marquee.dart';
import 'projects/projects_section.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  /// One key per [AppBarHeaders] value, in the same order.
  final List<GlobalKey> _sectionKeys =
      List.generate(AppBarHeaders.values.length, (_) => GlobalKey());

  int _activeSection = 0;

  ScrollController get _controller => widget.scrollController;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateActiveSection);
  }

  @override
  void dispose() {
    _controller.removeListener(_updateActiveSection);
    super.dispose();
  }

  /// Scroll spy: the active section is the last one whose top edge has passed
  /// the upper third of the viewport. Positions are read live, so it stays
  /// correct after resizes and content reflow.
  void _updateActiveSection() {
    if (!mounted) return;
    final viewport = MediaQuery.sizeOf(context).height;
    int active = 0;
    if (_controller.position.extentAfter < 2) {
      active = _sectionKeys.length - 1;
    } else {
      for (var i = 0; i < _sectionKeys.length; i++) {
        final box = _sectionKeys[i].currentContext?.findRenderObject();
        if (box is! RenderBox || !box.hasSize) continue;
        if (box.localToGlobal(Offset.zero).dy <= viewport * 0.35) active = i;
      }
    }
    if (active != _activeSection) {
      _activeSection = active;
      context.read<HomeBloc>().add(ChangeAppBarHeadersColorByColor(active));
    }
  }

  void _scrollToSection(int index) {
    final reduceMotion = context.reduceMotion;
    final duration =
        reduceMotion ? Duration.zero : const Duration(milliseconds: 1000);
    if (index == 0) {
      if (reduceMotion) {
        _controller.jumpTo(0);
      } else {
        _controller.animateTo(0, duration: duration, curve: AppMotion.inOut);
      }
      return;
    }
    final box = _sectionKeys[index].currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    // Land the section just below the floating app bar, not underneath it.
    final double target = (_controller.offset +
            box.localToGlobal(Offset.zero).dy -
            AppConstants.appBarHeight -
            (context.isMobile ? 36 : 44))
        .clamp(0.0, _controller.position.maxScrollExtent);
    if (reduceMotion) {
      _controller.jumpTo(target);
    } else {
      _controller.animateTo(target, duration: duration, curve: AppMotion.inOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: context.sectionGap);
    return BlocListener<HomeBloc, HomeState>(
      listenWhen: (previous, current) => current is AppBarHeadersIndexChanged,
      listener: (context, state) {
        if (state is AppBarHeadersIndexChanged) _scrollToSection(state.index);
      },
      child: Stack(
        children: [
          SingleChildScrollView(
            controller: _controller,
            child: Column(
              children: [
                IntroSection(key: _sectionKeys[AppBarHeaders.home.index]),
                const TechMarquee(),
                gap,
                ContentFrame(
                  child: AboutMeSection(
                    key: _sectionKeys[AppBarHeaders.aboutMe.index],
                  ),
                ),
                gap,
                ContentFrame(
                  child: ExpertiseSection(
                    key: _sectionKeys[AppBarHeaders.expertise.index],
                  ),
                ),
                gap,
                ContentFrame(
                  child: ExperienceSection(
                    key: _sectionKeys[AppBarHeaders.experience.index],
                  ),
                ),
                gap,
                ContentFrame(
                  child: ProjectsSection(
                    key: _sectionKeys[AppBarHeaders.projects.index],
                  ),
                ),
                gap,
                ContactSection(key: _sectionKeys[AppBarHeaders.contact.index]),
              ],
            ),
          ),
          const VerticalHeadersBuilder(),
        ],
      ),
    );
  }
}
