import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/morrow_theme.dart';

/// A calm paragraph rhythm for long-form stories and essays.
class ProseBody extends StatelessWidget {
  const ProseBody({required this.body, super.key});

  final String body;

  @override
  Widget build(BuildContext context) {
    final normalized = body.replaceAll('\r\n', '\n');
    final paragraphs = normalized.split(RegExp(r'\n[ \t]*\n+'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final paragraph in paragraphs)
          if (paragraph.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SelectableText(
                paragraph,
                style: GoogleFonts.literata(
                  color: MorrowColors.ink,
                  fontSize: 17,
                  height: 1.9,
                ),
              ),
            ),
      ],
    );
  }
}
