import 'package:flutter/material.dart';
import 'package:my_notes/constatnts.dart';
import 'package:my_notes/widgets/build_border.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final int maxLines;
  Function(String)? onChanged;
  CustomTextField({
    super.key,
    required this.hintText,
    this.onChanged,
    this.maxLines = 1,
  });
  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      onChanged: onChanged,
      style: TextStyle(fontSize: 14, color: Colors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14, color: kPrimaryColor),

        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(borderColor: kPrimaryColor),

        border: buildBorder(),
      ),
    );
  }
}
