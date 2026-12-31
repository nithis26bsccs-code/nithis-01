import 'package:material_ui/material_ui.dart';

import '../data/class_catalog.dart';
import '../models/skill_class.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  SkillCategory? _selectedCategory;
  String _selectedAgeGroup = 'All';
  String _selectedLocation = 'All';
  int? _maxBudget;
  String _selectedDayGroup = 'Any';

  static const _ageGroups = ['All', '4–6 yrs', '7–9 yrs', '10–13 yrs'];
  static const _locations = ['All', 'Downtown', 'Westside', 'North Park', 'Eastview'];
  static const _dayGroups = ['Any', 'Weekdays', 'Weekends'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesAgeGroup(SkillClass item) {
    switch (_selectedAgeGroup) {
      case '4–6 yrs':
        return item.ageMin <= 6 && item.ageMax >= 4;
      case '7–9 yrs':
        return item.ageMin <= 9 && item.ageMax >= 7;
      case '10–13 yrs':
        return item.ageMin <= 13 && item.ageMax >= 10;
      default:
        return true;
    }
  }

  bool _matchesDayGroup(SkillClass item) {
    if (_selectedDayGroup == 'Weekdays') {
      return item.availableDays.any((d) => ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'].contains(d));
    }
    if (_selectedDayGroup == 'Weekends') {
      return item.availableDays.any((d) => d == 'Sat' || d == 'Sun');
    }
    return true;
  }

  List<SkillClass> get _filteredClasses {
    final q = _query.trim().toLowerCase();
    return kSampleClasses.where((item) {
      if (q.isNotEmpty) {
        final matchesName = item.title.toLowerCase().contains(q);
        final matchesCategory = item.category.label.toLowerCase().contains(q);
        if (!matchesName && !matchesCategory) return false;
      }
      if (_selectedCategory != null && item.category != _selectedCategory) {
        return false;
      }
      if (!_matchesAgeGroup(item)) return false;
      if (_selectedLocation != 'All' && item.location != _selectedLocation) {
        return false;
      }
      if (_maxBudget != null && item.pricePerMonth > _maxBudget!) {
        return false;
      }
      if (!_matchesDayGroup(item)) return false;
      return true;
    }).toList();
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedCategory = null;
      _selectedAgeGroup = 'All';
      _selectedLocation = 'All';
      _maxBudget = null;
      _selectedDayGroup = 'Any';
    });
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredClasses;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Classes'),
        actions: [
          TextButton.icon(
            onPressed: _resetFilters,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Reset'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search by class name or category...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...SkillCategory.values.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: Icon(cat.icon, size: 16, color: cat.color),
                      label: Text(cat.label),
                      selected: _selectedCategory == cat,
                      onSelected: (_) => setState(() {
                        _selectedCategory = _selectedCategory == cat ? null : cat;
                      }),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _DropdownChip(
                  label: 'Age: $_selectedAgeGroup',
                  items: _ageGroups,
                  onSelected: (v) => setState(() => _selectedAgeGroup = v),
                ),
                const SizedBox(width: 8),
                _DropdownChip(
                  label: 'Location: $_selectedLocation',
                  items: _locations,
                  onSelected: (v) => setState(() => _selectedLocation = v),
                ),
                const SizedBox(width: 8),
                _DropdownChip(
                  label: _maxBudget == null ? 'Budget: Any' : 'Budget: ≤\$$_maxBudget',
                  items: const ['Any', 'Under \$60', 'Under \$90', 'Under \$120'],
                  onSelected: (v) {
                    setState(() {
                      if (v == 'Under \$60') {
                        _maxBudget = 60;
                      } else if (v == 'Under \$90') {
                        _maxBudget = 90;
                      } else if (v == 'Under \$120') {
                        _maxBudget = 120;
                      } else {
                        _maxBudget = null;
                      }
                    });
                  },
                ),
                const SizedBox(width: 8),
                _DropdownChip(
                  label: 'Days: $_selectedDayGroup',
                  items: _dayGroups,
                  onSelected: (v) => setState(() => _selectedDayGroup = v),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: Row(
              children: [
                Text(
                  '${results.length} ${results.length == 1 ? 'class' : 'classes'} found',
                  style: theme.textTheme.labelLarge,
                ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.search_off_rounded, size: 48),
                          const SizedBox(height: 12),
                          Text(
                            'No classes match your filters.',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: _resetFilters,
                            child: const Text('Clear All Filters'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = results[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: item.category.color.withValues(alpha: 0.12),
                                    child: Icon(item.category.icon, color: item.category.color),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(item.title, style: theme.textTheme.titleMedium),
                                        Text(
                                          '${item.providerName} • ${item.location}',
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '\$${item.pricePerMonth}/mo',
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(item.description, style: theme.textTheme.bodyMedium),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  Chip(
                                    label: Text('Ages ${item.ageMin}–${item.ageMax}'),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  Chip(
                                    label: Text(item.availableDays.join(', ')),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  Chip(
                                    avatar: const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                                    label: Text(item.rating.toStringAsFixed(1)),
                                    visualDensity: VisualDensity.compact,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _DropdownChip extends StatelessWidget {
  const _DropdownChip({
    required this.label,
    required this.items,
    required this.onSelected,
  });

  final String label;
  final List<String> items;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onSelected,
      itemBuilder: (context) => items
          .map((item) => PopupMenuItem<String>(value: item, child: Text(item)))
          .toList(),
      child: Chip(
        label: Text(label),
        deleteIcon: const Icon(Icons.arrow_drop_down_rounded, size: 18),
        onDeleted: null,
      ),
    );
  }
}
