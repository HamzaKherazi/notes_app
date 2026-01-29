import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_notes/constatnts.dart';
import 'package:my_notes/cubits/cubit/add_note_cubit.dart';
import 'package:my_notes/models/note.dart';
import 'package:my_notes/simple_bloc_observer.dart';
import 'package:my_notes/views/notes_view.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox(kNotesBox);
  Hive.registerAdapter(NoteAdapter());

  Bloc.observer = SimpleBlocObserver();

  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AddNoteCubit())],
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Color(0xFF303030),
          brightness: Brightness.dark,
        ),
        debugShowCheckedModeBanner: false,

        home: NotesView(),
      ),
    );
  }
}
