part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

/// The visitor asked to go to a section (nav click, hero CTA…).
class AppBarHeadersIndexChanged extends HomeState {
  final int index;

  /// Makes every request a distinct state, so asking for the same section
  /// twice in a row still scrolls to it.
  final int requestId;

  AppBarHeadersIndexChanged(this.index, this.requestId);

  @override
  List<Object?> get props => [index, requestId];
}

class AppBarHeadersAxisChanged extends HomeState {
  final AppBarHeadersAxis headersAxis;

  AppBarHeadersAxisChanged(this.headersAxis);

  @override
  List<Object?> get props => [headersAxis];
}

/// The active section changed because the page was scrolled.
class AppBarHeadersColorChangedByIndex extends HomeState {
  final int index;

  AppBarHeadersColorChangedByIndex(this.index);

  @override
  List<Object?> get props => [index];
}
