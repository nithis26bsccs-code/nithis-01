import 'package:material_ui/material_ui.dart';

import '../data/class_catalog.dart';
import '../data/review_catalog.dart';
import '../models/learning_centre.dart';
import '../widgets/class_card.dart';
import 'trial_booking_screen.dart';

class CentreProfileScreen extends StatelessWidget {
  const CentreProfileScreen({
    super.key,
    required this.centre,
  });

  final LearningCentre centre;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final classes = kSampleClasses
        .where((c) => c.providerName == centre.name)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(centre.name),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (centre.isDemo)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 20,
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Demo Listing — Sample learning centre profile for preview.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(centre.name, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  _InfoRow(icon: Icons.place_outlined, text: '${centre.location} • ${centre.address}'),
                  const SizedBox(height: 8),
                  _InfoRow(icon: Icons.phone_outlined, text: centre.phone),
                  const SizedBox(height: 8),
                  _InfoRow(icon: Icons.email_outlined, text: centre.email),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Available Classes (${classes.length})',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          ...classes.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ClassCard(
                skillClass: item,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TrialBookingScreen(initialClass: item),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Sample Parent Reviews (Demo)',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            'These are sample demo reviews for preview only, not real parent feedback.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          ...classes.expand((item) => reviewsForClass(item.id)).map(
            (review) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(review.parentName, style: theme.textTheme.titleMedium),
                        ),
                        const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(review.rating.toStringAsFixed(1), style: theme.textTheme.labelLarge),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(review.comment, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }
}
