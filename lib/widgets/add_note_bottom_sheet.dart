import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:my_notes/cubits/cubit/add_note_cubit.dart';
import 'package:my_notes/widgets/add_note_form.dart';
import 'package:my_notes/widgets/custom_snackbar.dart';

class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return // Keyboard aware
    BlocProvider(
      create: (context) => AddNoteCubit(),
      child: BlocListener<AddNoteCubit, AddNoteState>(
        listener: (context, state) {
          if (state is AddNoteSuccess) {
            Navigator.pop(context);
            CustomSnackBar.success(context, "Saved successfully!");
          }
          if (state is AddNoteFailing) {
            debugPrint('failed to add note');
          }
        },
        child: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(child: const AddNoteForm()),
        ),
      ),
    );
  }
}
