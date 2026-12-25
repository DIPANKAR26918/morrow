import 'package:flutter/material.dart';

import '../theme/morrow_theme.dart';

class MorrowPage extends StatelessWidget {
  const MorrowPage({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 40),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class MorrowWordmark extends StatelessWidget {
  const MorrowWordmark({this.compact = false, super.key});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Text(
      'morrow',
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: compact ? 31 : 37,
            height: 1,
            letterSpacing: -0.7,
            fontWeight: FontWeight.w400,
          ),
    );
  }
}

class MorrowEyebrow extends StatelessWidget {
  const MorrowEyebrow(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: MorrowColors.muted,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
    );
  }
}

class MorrowSectionHeader extends StatelessWidget {
  const MorrowSectionHeader(this.label, {this.trailing, super.key});

  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: MorrowEyebrow(label)),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class MorrowEmptyState extends StatelessWidget {
  const MorrowEmptyState({
    required this.icon,
    required this.title,
    required this.description,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: MorrowColors.accentWash,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: MorrowColors.accent, size: 22),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 30),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.7),
            ),
          ),
        ],
      ),
    );
  }
}

class MorrowCategoryChip extends StatelessWidget {
  const MorrowCategoryChip({
    required this.label,
    this.onTap,
    super.key,
  });

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: MorrowColors.surface,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: MorrowColors.border),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: MorrowColors.ink,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}
