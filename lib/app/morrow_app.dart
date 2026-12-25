import 'package:flutter/material.dart';

import '../core/theme/morrow_theme.dart';
import '../features/navigation/morrow_shell.dart';

class MorrowApp extends StatelessWidget {
  const MorrowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MORROW',
      debugShowCheckedModeBanner: false,
      theme: MorrowTheme.light,
      home: const MorrowShell(),
    );
  }
}
