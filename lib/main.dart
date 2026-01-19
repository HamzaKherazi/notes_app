import 'package:flutter/material.dart';
import 'package:my_notes/views/notes_view.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF303030),
        brightness: Brightness.dark,
      ),
      debugShowCheckedModeBanner: false,
      home: const NotesView(),
    );
  }
}
