import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:my_notes/constatnts.dart';
import 'package:my_notes/models/note.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial());

  List<Note>? notes;

  getAllNotes() {
    Box<Note> notesBox = Hive.box<Note>(kNotesBox);
    notes = notesBox.values.toList().reversed.toList();
    emit(NotesSuccess());
  }
}
