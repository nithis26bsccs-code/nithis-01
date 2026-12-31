import 'package:material_ui/material_ui.dart';

import '../models/skill_class.dart';

class ClassCard extends StatelessWidget {
  const ClassCard({
    super.key,
    required this.skillClass,
    this.onTap,
  });

  final SkillClass skillClass;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cat = skillClass.category;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: cat.color.withValues(alpha: 0.12),
                    child: Icon(cat.icon, color: cat.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(skillClass.title, style: theme.textTheme.titleMedium),
                        Text(
                          '${cat.label} • ${skillClass.providerName}',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '\$${skillClass.pricePerMonth}/mo',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(skillClass.description, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Chip(
                    avatar: const Icon(Icons.schedule_rounded, size: 16),
                    label: Text('${skillClass.availableDays.join(', ')} • ${skillClass.timeSlot}'),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    label: Text('Ages ${skillClass.ageMin}–${skillClass.ageMax}'),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    avatar: const Icon(Icons.place_outlined, size: 16),
                    label: Text(skillClass.location),
                    visualDensity: VisualDensity.compact,
                  ),
                  Chip(
                    avatar: const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                    label: Text(skillClass.rating.toStringAsFixed(1)),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
