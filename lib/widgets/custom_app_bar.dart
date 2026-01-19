import 'package:flutter/material.dart';
import 'package:my_notes/widgets/custom_search_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Notes', style: TextStyle(fontSize: 24)),
        Spacer(),
        CustomSearchIcon(),
      ],
    );
  }
}
