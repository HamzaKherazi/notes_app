import 'package:flutter/material.dart';
import 'package:my_notes/constatnts.dart';
import 'package:my_notes/widgets/build_border.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final int maxLines;
  final void Function(String?)? onSaved;
  final String? initialValue;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.maxLines = 1,
    this.onSaved,
    this.initialValue,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return 'this field is required!';
        } else {
          return null;
        }
      },
      onSaved: onSaved,
      maxLines: maxLines,
      style: TextStyle(fontSize: 14, color: Colors.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: 14,
          color: const Color.fromARGB(255, 189, 189, 189),
        ),

        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(borderColor: kPrimaryColor, width: 2),

        border: buildBorder(),
      ),
    );
  }
}
