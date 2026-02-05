part of 'notes_cubit.dart';

@immutable
abstract class NotesState {}

class NotesInitial extends NotesState {}

class NotesLoading extends NotesState {}

class NotesSuccess extends NotesState {
  final List<Note> notesList;

  NotesSuccess({required this.notesList});
}

class NotesFailure extends NotesState {
  final String errMessage;

  NotesFailure({required this.errMessage});
}
