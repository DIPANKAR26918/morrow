import 'package:flutter/material.dart';

import '../../core/theme/morrow_theme.dart';
import '../../core/widgets/editorial_widgets.dart';
import '../discovery/creative_categories.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    final categories = creativeCategories.where((category) {
      return normalized.isEmpty ||
          category.name.toLowerCase().contains(normalized) ||
          category.description.toLowerCase().contains(normalized) ||
          category.slug.contains(normalized);
    }).toList(growable: false);

    return MorrowPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MorrowWordmark(compact: true),
          const SizedBox(height: 39),
          const MorrowEyebrow('LOOK A LITTLE CLOSER'),
          const SizedBox(height: 12),
          Text('Find what\nmoves you.', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 15),
          Text(
            'Begin with a creative form. Follow a thought, a feeling, '
            'or an image that stays with you.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.75),
          ),
          const SizedBox(height: 28),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search creative forms',
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded, size: 18),
                    ),
            ),
          ),
          const SizedBox(height: 35),
          MorrowSectionHeader(
            'A LIBRARY OF FORMS',
            trailing: Text(
              categories.length.toString().padLeft(2, '0'),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: MorrowColors.subtle,
                  ),
            ),
          ),
          const SizedBox(height: 10),
          for (var index = 0; index < categories.length; index++)
            _CategoryRow(index: index + 1, category: categories[index]),
          if (categories.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Text(
                'No creative forms match "$_query".',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.index, required this.category});

  final int index;
  final CreativeCategory category;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 78),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: MorrowColors.border)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text(
              index.toString().padLeft(2, '0'),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: MorrowColors.subtle,
                  ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 27),
                  ),
                  const SizedBox(height: 2),
                  Text(category.description, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
          const Icon(Icons.north_east_rounded, size: 17, color: MorrowColors.subtle),
        ],
      ),
    );
  }
}
