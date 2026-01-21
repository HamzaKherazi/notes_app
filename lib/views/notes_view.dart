import 'package:flutter/material.dart';
import 'package:my_notes/widgets/notes_view_body.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 186, 112, 0),
        onPressed: () {},
        child: Icon(Icons.add, size: 24),
      ),
      body: const NotesViewBody(),
    );
  }
}
