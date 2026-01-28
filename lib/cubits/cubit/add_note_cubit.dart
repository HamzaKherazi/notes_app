import 'package:bloc/bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_notes/constatnts.dart';
import 'package:my_notes/models/note.dart';

part 'add_note_state.dart';

class AddNoteCubit extends Cubit<AddNoteState> {
  AddNoteCubit() : super(AddNoteInitial());

  void addNote(Note note) async {
    emit(AddNoteLoading());
    try {
      var notesBox = Hive.box<Note>(kNotesBox);
      await notesBox.add(note);
      emit(AddNoteSuccess());
    } catch (e) {
      emit(AddNoteFailing(errMessage: 'failed to add note'));
    }
  }
}
