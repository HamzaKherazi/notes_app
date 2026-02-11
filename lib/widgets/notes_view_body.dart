import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_notes/cubits/notes_cubit/notes_cubit.dart';
import 'package:my_notes/widgets/custom_app_bar.dart';
import 'package:my_notes/widgets/notes_list_view.dart';
import 'package:my_notes/widgets/search_text_field.dart';
import 'package:my_notes/widgets/searched_notes_list_view.dart';

class NotesViewBody extends StatefulWidget {
  const NotesViewBody({super.key});

  @override
  State<NotesViewBody> createState() => _NotesViewBodyState();
}

class _NotesViewBodyState extends State<NotesViewBody> {
  bool isSearching = false;
  String searhText = '';
  @override
  void initState() {
    BlocProvider.of<NotesCubit>(context).getAllNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // FIXED App Bar Section - This will NOT scroll
          const SizedBox(height: 40),
          isSearching
              ? SearchTextField(
                  onChanged: (data) {
                    setState(() {
                      searhText = data;
                    });
                  },
                  onPressed: () {
                    setState(() {
                      isSearching = false;
                    });
                  },
                )
              : CustomAppBar(
                  title: 'Notes',
                  icon: Icons.search,
                  onPressed: () {
                    setState(() {
                      isSearching = true;
                    });
                  },
                ),

          Expanded(
            child: isSearching
                ? SearchedNotesListView(searchText: searhText)
                : NotesListView(),
          ),
        ],
      ),
    );
  }
}
