import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_notes/constatnts.dart';
import 'package:my_notes/cubits/notes_cubit/notes_cubit.dart';
import 'package:my_notes/widgets/custom_app_bar.dart';
import 'package:my_notes/widgets/notes_list_view.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    BlocProvider.of<NotesCubit>(context).getAllNotes();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // FIXED App Bar Section - This will NOT scroll
          const SizedBox(height: 50),
          CustomAppBar(title: 'Notes', icon: Icons.search, onTap: () {}),

          // SCROLLABLE ListView - This will scroll INDEPENDENTLY
          BlocBuilder<NotesCubit, NotesState>(
            builder: (context, state) {
              if (state is NotesInitial || state is NotesLoading) {
                return Center(
                  child: CircularProgressIndicator(color: kPrimaryColor),
                );
              } else if (state is NotesSuccess) {
                return Expanded(
                  child: NotesListView(notesList: state.notesList),
                );
              } else {
                return Center(child: Text('failed to get notes'));
              }
            },
          ),
        ],
      ),
    );
  }
}
