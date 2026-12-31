import 'package:material_ui/material_ui.dart';

import '../data/class_catalog.dart';
import '../models/skill_class.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExplore,
  });

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featured = kSampleClasses.where((c) => c.isFeatured).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('SkillSprout'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find the right class for your child',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Browse Music, Dance, Art, Sports, and Robotics classes nearby.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: onExplore,
                    icon: const Icon(Icons.search_rounded),
                    label: const Text('Explore All Classes'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Categories', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: SkillCategory.values.map((cat) {
              return ActionChip(
                avatar: Icon(cat.icon, size: 18, color: cat.color),
                label: Text(cat.label),
                onPressed: onExplore,
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('Featured Classes', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          ...featured.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: item.category.color.withValues(alpha: 0.12),
                    child: Icon(item.category.icon, color: item.category.color),
                  ),
                  title: Text(item.title, style: theme.textTheme.titleMedium),
                  subtitle: Text('${item.providerName} • Ages ${item.ageMin}–${item.ageMax}'),
                  trailing: Text(
                    '\$${item.pricePerMonth}/mo',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  onTap: onExplore,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
