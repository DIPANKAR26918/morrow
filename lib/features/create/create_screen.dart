import 'package:flutter/material.dart';

import '../../core/theme/morrow_theme.dart';
import '../../core/widgets/editorial_widgets.dart';
import '../content/poetry_body.dart';
import '../content/prose_body.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _titleController = TextEditingController();
  final _synopsisController = TextEditingController();
  final _bodyController = TextEditingController();
  String? _format;

  @override
  void dispose() {
    _titleController.dispose();
    _synopsisController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _choose(String format) {
    setState(() {
      _format = format;
      _titleController.clear();
      _synopsisController.clear();
      _bodyController.clear();
    });
  }

  void _preview() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: MorrowColors.canvas,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const MorrowEyebrow('A QUIET FIRST LOOK'),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  _titleController.text.trim().isEmpty ? 'Untitled' : _titleController.text.trim(),
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                if (_format == 'story' && _synopsisController.text.trim().isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(_synopsisController.text.trim()),
                ],
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: _format == 'poetry'
                        ? PoetryBody(body: _bodyController.text)
                        : ProseBody(body: _bodyController.text),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_format != null) return _editor(context);

    return MorrowPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MorrowEyebrow('YOUR WRITING DESK'),
          const SizedBox(height: 12),
          Text('Let the idea\nfind its form.', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 15),
          Text(
            'A poem needs room for silence. A story needs space to unfold. '
            'Choose a form and give your idea the page it deserves.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.75),
          ),
          const SizedBox(height: 34),
          const Divider(height: 1),
          _FormatTile(number: '01', title: 'Poetry', description: 'Let language breathe, line by line.', onTap: () => _choose('poetry')),
          _FormatTile(number: '02', title: 'Short story', description: 'Make a little room for another world.', onTap: () => _choose('story')),
          _FormatTile(number: '03', title: 'Text & essay', description: 'Give an idea the space to unfold.', onTap: () => _choose('essay')),
          _FormatTile(number: '04', title: 'Visual art', description: 'Share a photograph or a piece of art.', onTap: () => _choose('visual')),
          const SizedBox(height: 18),
          const _BackendNote(),
        ],
      ),
    );
  }

  Widget _editor(BuildContext context) {
    final isPoetry = _format == 'poetry';
    final isStory = _format == 'story';
    final isVisual = _format == 'visual';
    final title = switch (_format) {
      'poetry' => 'A new poem',
      'story' => 'A new story',
      'essay' => 'A new essay',
      _ => 'A new artwork',
    };

    return MorrowPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextButton.icon(
            onPressed: () => setState(() => _format = null),
            icon: const Icon(Icons.arrow_back_rounded, size: 17),
            label: const Text('BACK TO FORMATS'),
          ),
          const SizedBox(height: 20),
          const MorrowEyebrow('THE FIRST DRAFT'),
          const SizedBox(height: 10),
          Text(title, style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 24),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(hintText: 'Give it a title'),
          ),
          if (isStory) ...[
            const SizedBox(height: 13),
            TextField(
              controller: _synopsisController,
              minLines: 2,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'A short synopsis'),
            ),
          ],
          if (isVisual) ...[
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: MorrowColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: MorrowColors.border),
              ),
              child: const Column(
                children: [
                  Icon(Icons.image_outlined, color: MorrowColors.accent, size: 26),
                  SizedBox(height: 10),
                  Text('Artwork selection will be added with media storage.'),
                ],
              ),
            ),
          ] else ...[
            const SizedBox(height: 18),
            TextField(
              controller: _bodyController,
              minLines: isPoetry ? 9 : 12,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              style: Theme.of(context).textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: isPoetry
                    ? 'Write a line.\nLeave a little silence between stanzas.'
                    : 'Begin wherever the thought takes you.',
                alignLabelWithHint: true,
              ),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _preview,
              icon: const Icon(Icons.visibility_outlined, size: 18),
              label: const Text('Preview'),
            ),
          ),
          const SizedBox(height: 18),
          const _BackendNote(),
        ],
      ),
    );
  }
}

class _FormatTile extends StatelessWidget {
  const _FormatTile({
    required this.number,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final String number;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 84),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: MorrowColors.border)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 36,
              child: Text(
                number,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: MorrowColors.subtle),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 27)),
                    const SizedBox(height: 3),
                    Text(description, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            const Icon(Icons.north_east_rounded, size: 17, color: MorrowColors.subtle),
          ],
        ),
      ),
    );
  }
}

class _BackendNote extends StatelessWidget {
  const _BackendNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: MorrowColors.accentWash,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        'This is a local interface preview. Draft saving, media uploads and publishing '
        'will be connected only after the backend direction is chosen.',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MorrowColors.ink,
              height: 1.6,
            ),
      ),
    );
  }
}
