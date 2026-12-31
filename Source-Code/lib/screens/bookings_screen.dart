import 'package:material_ui/material_ui.dart';

import '../data/booking_store.dart';
import '../models/trial_booking.dart';
import 'trial_booking_screen.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({
    super.key,
    required this.onExplore,
  });

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookings'),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TrialBookingScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add_rounded),
            label: const Text('New Trial'),
          ),
        ],
      ),
      body: ValueListenableBuilder<List<TrialBooking>>(
        valueListenable: BookingStore.bookings,
        builder: (context, bookings, _) {
          if (bookings.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.calendar_today_rounded, size: 56, color: theme.colorScheme.primary),
                    const SizedBox(height: 12),
                    Text('No trial bookings yet', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 8),
                    Text(
                      'Request a trial class from Explore or tap New Trial above.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: onExplore,
                      icon: const Icon(Icons.explore_outlined),
                      label: const Text('Find a Class'),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            itemCount: bookings.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final b = bookings[index];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  leading: CircleAvatar(
                    backgroundColor: b.skillClass.category.color.withValues(alpha: 0.12),
                    child: Icon(b.skillClass.category.icon, color: b.skillClass.category.color),
                  ),
                  title: Text(b.skillClass.title, style: theme.textTheme.titleMedium),
                  subtitle: Text(
                    '${b.selectedDay} • ${b.selectedTime}\n${b.skillClass.providerName} (Demo Booking)',
                  ),
                  isThreeLine: true,
                  trailing: Text(
                    '\$${b.skillClass.pricePerMonth}/mo',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
