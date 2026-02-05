import 'package:flutter/material.dart';
import 'package:my_notes/models/note.dart';
import 'package:my_notes/widgets/note_item.dart';

class NotesListView extends StatelessWidget {
  const NotesListView({super.key, required this.notesList});

  final List<Note> notesList;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: notesList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: NoteItem(note: notesList[index]),
          );
        },
      ),
    );
  }
}
