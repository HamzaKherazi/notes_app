import 'package:flutter/material.dart';
import 'package:my_notes/models/note.dart';

import 'package:my_notes/widgets/edit_note_view_body.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({super.key, required this.note});
  final Note note;

  static String id = 'EditNoteView';

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: EditNoteViewBody(note: note));
  }
}
