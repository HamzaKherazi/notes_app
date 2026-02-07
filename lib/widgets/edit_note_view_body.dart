import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_notes/cubits/notes_cubit/notes_cubit.dart';
import 'package:my_notes/models/note.dart';
import 'package:my_notes/widgets/custom_app_bar.dart';
import 'package:my_notes/widgets/custom_text_field.dart';

class EditNoteViewBody extends StatefulWidget {
  const EditNoteViewBody({super.key, required this.note});
  final Note note;

  @override
  State<EditNoteViewBody> createState() => _EditNoteViewBodyState();
}

class _EditNoteViewBodyState extends State<EditNoteViewBody> {
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  String? title, content;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 50),
          CustomAppBar(
            title: 'Edit Note',
            icon: Icons.done,
            onPressed: () {
              //validation
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();

                //save note
                widget.note.title = title!;
                widget.note.content = content!;
                widget.note.save();

                BlocProvider.of<NotesCubit>(context).getAllNotes();
                Navigator.pop(context);
              } else {
                autovalidateMode = AutovalidateMode.always;
                setState(() {});
              }
            },
          ),
          const SizedBox(height: 40),

          Form(
            key: formKey,
            autovalidateMode: autovalidateMode,
            child: Column(
              children: [
                CustomTextField(
                  hintText: 'title',
                  initialValue: widget.note.title,
                  onSaved: (value) {
                    title = value;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  hintText: 'Content',
                  initialValue: widget.note.content,
                  maxLines: 5,
                  onSaved: (value) {
                    content = value;
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
