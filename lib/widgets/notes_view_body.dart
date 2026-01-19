import 'package:flutter/material.dart';
import 'package:my_notes/widgets/custom_app_bar.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [const SizedBox(height: 40), const CustomAppBar()],
      ),
    );
  }
}
