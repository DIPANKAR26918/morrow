import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/morrow_theme.dart';

/// Preserves authorial line breaks and separates stanzas.
class PoetryBody extends StatelessWidget {
  const PoetryBody({required this.body, super.key});

  final String body;

  @override
  Widget build(BuildContext context) {
    final normalized = body.replaceAll('\r\n', '\n');
    final stanzas = normalized.split(RegExp(r'\n[ \t]*\n+'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final stanza in stanzas)
          if (stanza.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: SelectableText(
                stanza,
                style: GoogleFonts.literata(
                  color: MorrowColors.ink,
                  fontSize: 18,
                  height: 1.9,
                ),
              ),
            ),
      ],
    );
  }
}
