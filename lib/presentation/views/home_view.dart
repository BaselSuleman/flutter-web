import 'package:flutter/material.dart';

import '../../core/widgets/scroll_reveal.dart';
import '../widgets/app_bar/home_app_bar.dart';
import '../widgets/body/home_body.dart';

/// The single page of the portfolio. Owns the page [ScrollController] and
/// shares it with the app bar (scroll progress) and the body (sections,
/// reveals, parallax) through [ScrollControllerProvider].
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScrollControllerProvider(
      controller: _controller,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: HomeAppBar(scrollController: _controller),
        body: HomeBody(scrollController: _controller),
      ),
    );
  }
}
