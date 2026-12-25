import 'package:flutter/material.dart';

import '../../core/theme/morrow_theme.dart';
import '../../core/widgets/editorial_widgets.dart';
import '../discovery/creative_categories.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({required this.onExplore, super.key});

  final VoidCallback onExplore;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _followingSelected = false;

  @override
  Widget build(BuildContext context) {
    return MorrowPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const MorrowWordmark(),
              const Spacer(),
              IconButton(
                tooltip: 'Explore',
                onPressed: widget.onExplore,
                icon: const Icon(Icons.search_rounded, size: 23),
              ),
            ],
          ),
          const SizedBox(height: 44),
          const MorrowEyebrow('A HOME FOR WHAT YOU CREATE'),
          const SizedBox(height: 13),
          Text(
            'Every voice has\nits own weather.',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 17),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              'A poem, a story, a sketch, a photograph. '
              'Discover the small worlds people make and share.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 15,
                    height: 1.8,
                  ),
            ),
          ),
          const SizedBox(height: 38),
          const MorrowSectionHeader('FIND YOUR FORM'),
          const SizedBox(height: 15),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              for (final category in creativeCategories.take(5))
                MorrowCategoryChip(
                  label: category.name,
                  onTap: widget.onExplore,
                ),
            ],
          ),
          const SizedBox(height: 42),
          const Divider(height: 1),
          const SizedBox(height: 21),
          MorrowSectionHeader(
            'THE READING ROOM',
            trailing: const Icon(Icons.tune_rounded, color: MorrowColors.muted, size: 18),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _FeedTab(
                label: 'For you',
                selected: !_followingSelected,
                onTap: () => setState(() => _followingSelected = false),
              ),
              const SizedBox(width: 25),
              _FeedTab(
                label: 'Following',
                selected: _followingSelected,
                onTap: () => setState(() => _followingSelected = true),
              ),
            ],
          ),
          const Divider(height: 1),
          const MorrowEmptyState(
            icon: Icons.menu_book_outlined,
            title: 'The first page is still blank.',
            description: 'When creators publish, their poems, stories and images '
                'will find their place here. We will not fill this room with made-up posts.',
          ),
        ],
      ),
    );
  }
}

class _FeedTab extends StatelessWidget {
  const _FeedTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12, top: 7),
        child: Column(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: selected ? MorrowColors.ink : MorrowColors.muted,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 10),
            Container(
              height: 2,
              width: label == 'Following' ? 69 : 52,
              color: selected ? MorrowColors.accent : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
