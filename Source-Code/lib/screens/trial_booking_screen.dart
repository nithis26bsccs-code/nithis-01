import 'package:material_ui/material_ui.dart';

import '../data/booking_store.dart';
import '../data/class_catalog.dart';
import '../models/skill_class.dart';
import '../models/trial_booking.dart';

class TrialBookingScreen extends StatefulWidget {
  const TrialBookingScreen({
    super.key,
    this.initialClass,
  });

  final SkillClass? initialClass;

  @override
  State<TrialBookingScreen> createState() => _TrialBookingScreenState();
}

class _TrialBookingScreenState extends State<TrialBookingScreen> {
  late SkillClass _selectedClass;
  late String _selectedDay;
  late String _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedClass = widget.initialClass ?? kSampleClasses.first;
    _selectedDay = _selectedClass.availableDays.first;
    _selectedTime = _selectedClass.timeSlot;
  }

  void _onClassChanged(SkillClass? value) {
    if (value == null) return;
    setState(() {
      _selectedClass = value;
      _selectedDay = value.availableDays.first;
      _selectedTime = value.timeSlot;
    });
  }

  void _confirmBooking() {
    final booking = TrialBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      skillClass: _selectedClass,
      selectedDay: _selectedDay,
      selectedTime: _selectedTime,
      createdAt: DateTime.now(),
    );
    BookingStore.addBooking(booking);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Demo trial booked for ${_selectedClass.title} ($_selectedDay)!'),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Book a Trial Class')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Text('1. Choose a Class', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButtonFormField<SkillClass>(
            initialValue: _selectedClass,
            items: kSampleClasses
                .map(
                  (c) => DropdownMenuItem<SkillClass>(
                    value: c,
                    child: Text('${c.title} (${c.category.label})'),
                  ),
                )
                .toList(),
            onChanged: _onClassChanged,
          ),
          const SizedBox(height: 20),
          Text('2. Choose Available Day', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: _selectedClass.availableDays.map((day) {
              return ChoiceChip(
                label: Text(day),
                selected: _selectedDay == day,
                onSelected: (_) => setState(() => _selectedDay = day),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('3. Trial Time', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [_selectedClass.timeSlot, '10:30 AM – 11:30 AM'].map((slot) {
              return ChoiceChip(
                label: Text(slot),
                selected: _selectedTime == slot,
                onSelected: (_) => setState(() => _selectedTime = slot),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Card(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Demo Booking Summary', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Text('Class: ${_selectedClass.title}', style: theme.textTheme.bodyLarge),
                  Text('Centre: ${_selectedClass.providerName}', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  Text('Day: $_selectedDay', style: theme.textTheme.bodyLarge),
                  Text('Time: $_selectedTime', style: theme.textTheme.bodyLarge),
                  const SizedBox(height: 6),
                  Text(
                    'Monthly Fee: \$${_selectedClass.pricePerMonth}/mo (Demo Trial)',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _confirmBooking,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: const Text('Confirm Demo Booking'),
          ),
        ],
      ),
    );
  }
}
