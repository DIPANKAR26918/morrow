import 'package:flutter/material.dart';

import '../../core/theme/morrow_theme.dart';
import '../../core/widgets/editorial_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MorrowPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MorrowEyebrow('YOUR CREATIVE IDENTITY'),
          const SizedBox(height: 12),
          Text('A page that\nfeels like you.', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 15),
          Text(
            'Your profile will bring your published work, creative interests '
            'and collections together in one considered place.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.75),
          ),
          const SizedBox(height: 38),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 22),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: MorrowColors.accentWash,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(Icons.person_outline_rounded, size: 25, color: MorrowColors.accent),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your name, your point of view.', style: Theme.of(context).textTheme.labelLarge),
                      const SizedBox(height: 5),
                      Text(
                        'A bio, a selection of interests and the work you choose to feature.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          const SizedBox(height: 17),
          Text(
            'Account creation and profile setup will follow the authentication decision. '
            'No sample identity or statistics are shown here.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MorrowColors.muted,
                  height: 1.65,
                ),
          ),
        ],
      ),
    );
  }
}
