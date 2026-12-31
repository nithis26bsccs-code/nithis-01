import 'skill_class.dart';

class TrialBooking {
  const TrialBooking({
    required this.id,
    required this.skillClass,
    required this.selectedDay,
    required this.selectedTime,
    required this.createdAt,
  });

  final String id;
  final SkillClass skillClass;
  final String selectedDay;
  final String selectedTime;
  final DateTime createdAt;
}
