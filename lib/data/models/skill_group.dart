import 'package:flutter/widgets.dart';

/// A category of related skills, shown as one tile in the expertise grid.
class SkillGroup {
  final String title;
  final String summary;
  final IconData icon;
  final List<String> skills;

  const SkillGroup({
    required this.title,
    required this.summary,
    required this.icon,
    required this.skills,
  });
}

/// One layer of the app architecture diagram.
class ArchitectureLayer {
  final String name;
  final String role;
  final String description;
  final List<String> parts;

  const ArchitectureLayer({
    required this.name,
    required this.role,
    required this.description,
    required this.parts,
  });
}

/// A named principle or practice with a one-line explanation.
class Principle {
  final String name;
  final String description;

  const Principle({required this.name, required this.description});
}
