import 'package:flutter/material.dart';

import 'screens/notes_screen.dart';
import 'theme.dart';

void main() => runApp(const NotesApp());

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Notes',
      debugShowCheckedModeBanner: false,
      theme: appTheme(const Color(0xFFAD1457)),
      home: const NotesScreen(),
    );
  }
}