import 'package:material_ui/material_ui.dart';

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
      appBar: AppBar(title: const Text('Bookings')),
      body: Center(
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
                'Request a trial class from Explore to track your upcoming sessions.',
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
      ),
    );
  }
}
