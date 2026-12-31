import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text('SkillSprout', style: theme.textTheme.titleMedium),
                  subtitle: const Text('Version 1.0.0 • Offline-first'),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.palette_outlined),
                  title: Text('Appearance'),
                  subtitle: Text('Follows system light/dark theme'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
