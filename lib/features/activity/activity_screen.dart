import 'package:flutter/material.dart';

import '../../core/widgets/editorial_widgets.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MorrowPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MorrowEyebrow('YOUR COMMUNITY'),
          const SizedBox(height: 12),
          Text('A little\nrecognition.', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 15),
          Text(
            'Replies, appreciations and new connections will gather here. '
            'Only real activity will appear in this space.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.75),
          ),
          const MorrowEmptyState(
            icon: Icons.notifications_none_rounded,
            title: 'Nothing to catch up on.',
            description: 'When someone responds to your work or follows your page, '
                'you will find it here.',
          ),
        ],
      ),
    );
  }
}
