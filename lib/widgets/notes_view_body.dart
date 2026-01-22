import 'package:flutter/material.dart';
import 'package:my_notes/widgets/custom_app_bar.dart';
import 'package:my_notes/widgets/notes_list_view.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // FIXED App Bar Section - This will NOT scroll
          const SizedBox(height: 50),
          CustomAppBar(title: 'Notes', icon: Icons.search, onTap: () {}),

          // SCROLLABLE ListView - This will scroll INDEPENDENTLY
          Expanded(child: NotesListView()),
        ],
      ),
    );
  }
}
