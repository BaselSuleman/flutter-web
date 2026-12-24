class ExperienceItemData {
  final String company;
  final String role;
  final String period;
  final String location;
  final List<String> highlights;

  const ExperienceItemData({
    required this.company,
    required this.role,
    required this.period,
    required this.location,
    required this.highlights,
  });
}

/// A headline number with its label, e.g. "6+" / "Years experience".
class Stat {
  final String value;
  final String label;

  const Stat({required this.value, required this.label});
}

/// A measurable outcome or responsibility taken from the work history.
class Achievement {
  final String headline;
  final String detail;
  final String source;

  const Achievement({
    required this.headline,
    required this.detail,
    required this.source,
  });
}
