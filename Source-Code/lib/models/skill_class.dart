import 'package:material_ui/material_ui.dart';

enum SkillCategory {
  music('Music', Icons.music_note_rounded, Color(0xFF7C3AED)),
  dance('Dance', Icons.directions_run_rounded, Color(0xFFDB2777)),
  art('Art', Icons.palette_rounded, Color(0xFFD97706)),
  sports('Sports', Icons.sports_soccer_rounded, Color(0xFF059669)),
  robotics('Robotics', Icons.smart_toy_rounded, Color(0xFF0284C7));

  const SkillCategory(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

class SkillClass {
  const SkillClass({
    required this.id,
    required this.title,
    required this.category,
    required this.providerName,
    required this.location,
    required this.ageMin,
    required this.ageMax,
    required this.pricePerMonth,
    required this.availableDays,
    required this.timeSlot,
    required this.rating,
    required this.description,
    this.isFeatured = false,
  });

  final String id;
  final String title;
  final SkillCategory category;
  final String providerName;
  final String location;
  final int ageMin;
  final int ageMax;
  final int pricePerMonth;
  final List<String> availableDays;
  final String timeSlot;
  final double rating;
  final String description;
  final bool isFeatured;
}
