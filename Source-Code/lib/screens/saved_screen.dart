import 'package:material_ui/material_ui.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.onExplore,
  });

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Classes')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bookmark_border_rounded, size: 56, color: theme.colorScheme.primary),
              const SizedBox(height: 12),
              Text('No saved classes yet', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                'Bookmark classes you like to compare them here.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onExplore,
                icon: const Icon(Icons.search_rounded),
                label: const Text('Browse Classes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
