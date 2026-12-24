class Project {
  final String name;

  /// Short domain label shown above the name, e.g. "Medical marketplace".
  final String category;
  final List<String> imageUrl;
  final String description;

  /// Capabilities and integrations called out in the project's description.
  final List<String> tags;
  final String? githubRepoLink;
  final String? previewLink;
  final String? googlePlay;
  final String? appStore;
  final String? driveUrl;

  const Project({
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.description,
    this.tags = const [],
    this.githubRepoLink,
    this.previewLink,
    this.googlePlay,
    this.appStore,
    this.driveUrl,
  });

  /// Some listings only exist on Google Play and reuse that URL for
  /// [appStore]; treat those as Android-only.
  bool get hasAppStore => appStore != null && appStore != googlePlay;
  bool get hasGooglePlay => googlePlay != null;
}
