import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_notes/cubits/notes_cubit/notes_cubit.dart';
import 'package:my_notes/models/note.dart';
import 'package:my_notes/widgets/note_item.dart';

class SearchedNotesListView extends StatefulWidget {
  const SearchedNotesListView({super.key, required this.searchText});
  final String searchText;

  @override
  State<SearchedNotesListView> createState() => _SearchedNotesListViewState();
}

class _SearchedNotesListViewState extends State<SearchedNotesListView> {
  late List<Note> allNotes;
  @override
  void initState() {
    allNotes = BlocProvider.of<NotesCubit>(context).notes!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) {
        List<Note> searchedNotes = widget.searchText == ''
            ? allNotes
            : allNotes
                  .where(
                    (element) => element.title.toLowerCase().contains(
                      widget.searchText.toLowerCase(),
                    ),
                  )
                  .toList();
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: searchedNotes.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: NoteItem(note: searchedNotes[index]),
              );
            },
          ),
        );
      },
    );
  }
}
