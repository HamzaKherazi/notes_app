import 'package:flutter/material.dart';
import 'package:my_notes/widgets/add_note_form.dart';

class NoteBottomSheet extends StatelessWidget {
  const NoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ), // Keyboard aware
      child: SingleChildScrollView(child: AddNoteForm()),
    );
  }
}
