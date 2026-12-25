import 'package:flutter/material.dart';

import '../../core/theme/morrow_theme.dart';
import '../activity/activity_screen.dart';
import '../create/create_screen.dart';
import '../explore/explore_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';

class MorrowShell extends StatefulWidget {
  const MorrowShell({super.key});

  @override
  State<MorrowShell> createState() => _MorrowShellState();
}

class _MorrowShellState extends State<MorrowShell> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    HomeScreen(onExplore: () => _selectTab(1)),
    const ExploreScreen(),
    const CreateScreen(),
    const ActivityScreen(),
    const ProfileScreen(),
  ];

  void _selectTab(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 920;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: isWide
            ? Row(
                children: [
                  _WideNavigation(selectedIndex: _selectedIndex, onSelected: _selectTab),
                  const VerticalDivider(width: 1, thickness: 1, color: MorrowColors.border),
                  Expanded(
                    child: IndexedStack(index: _selectedIndex, children: _pages),
                  ),
                ],
              )
            : IndexedStack(index: _selectedIndex, children: _pages),
      ),
      bottomNavigationBar: isWide
          ? null
          : _BottomNavigation(selectedIndex: _selectedIndex, onSelected: _selectTab),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({required this.selectedIndex, required this.onSelected});

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const items = <(IconData, String)>[
    (Icons.home_outlined, 'Home'),
    (Icons.explore_outlined, 'Explore'),
    (Icons.add_rounded, 'Create'),
    (Icons.notifications_none_rounded, 'Activity'),
    (Icons.person_outline_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: MorrowColors.surface,
        border: Border(top: BorderSide(color: MorrowColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 65,
          child: Row(
            children: [
              for (var index = 0; index < items.length; index++)
                Expanded(
                  child: _NavigationItem(
                    icon: items[index].$1,
                    label: items[index].$2,
                    selected: selectedIndex == index,
                    isCreate: index == 2,
                    onTap: () => onSelected(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.isCreate,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool isCreate;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? MorrowColors.accent : MorrowColors.muted;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isCreate)
                Container(
                  width: 37,
                  height: 34,
                  decoration: BoxDecoration(
                    color: MorrowColors.accent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.add_rounded, size: 22, color: MorrowColors.surface),
                )
              else
                Icon(icon, size: 21, color: foreground),
              const SizedBox(height: 3),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 9,
                      color: foreground,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WideNavigation extends StatelessWidget {
  const _WideNavigation({required this.selectedIndex, required this.onSelected});

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const items = <(IconData, String)>[
    (Icons.home_outlined, 'Home'),
    (Icons.explore_outlined, 'Explore'),
    (Icons.add_rounded, 'Create'),
    (Icons.notifications_none_rounded, 'Activity'),
    (Icons.person_outline_rounded, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 224,
      color: MorrowColors.canvas,
      padding: const EdgeInsets.fromLTRB(20, 24, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('morrow', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 37)),
          const SizedBox(height: 5),
          Text('A home for what you create.', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 48),
          for (var index = 0; index < items.length; index++)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: _WideNavigationItem(
                icon: items[index].$1,
                label: items[index].$2,
                selected: selectedIndex == index,
                onTap: () => onSelected(index),
              ),
            ),
          const Spacer(),
          Text(
            'MAKE SOMETHING\nTHAT STAYS.',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: MorrowColors.subtle,
                  letterSpacing: 1.2,
                  height: 1.7,
                ),
          ),
        ],
      ),
    );
  }
}

class _WideNavigationItem extends StatelessWidget {
  const _WideNavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? MorrowColors.accentWash : Colors.transparent,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Icon(icon, size: 19, color: selected ? MorrowColors.accent : MorrowColors.muted),
              const SizedBox(width: 13),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: selected ? MorrowColors.accent : MorrowColors.ink,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
