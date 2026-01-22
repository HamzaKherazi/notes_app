import 'package:flutter/material.dart';
import 'package:my_notes/widgets/custom_app_bar.dart';
import 'package:my_notes/widgets/custom_text_field.dart';

class EditNoteViewBody extends StatelessWidget {
  const EditNoteViewBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 50),
          CustomAppBar(title: 'Edit Note', icon: Icons.done),
          const SizedBox(height: 40),

          CustomTextField(hintText: 'title'),
          const SizedBox(height: 16),

          CustomTextField(hintText: 'Content', maxLines: 5),
        ],
      ),
    );
  }
}
