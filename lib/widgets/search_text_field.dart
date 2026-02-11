import 'package:flutter/material.dart';

class SearchTextField extends StatelessWidget {
  final String? hintText;
  final Function(String)? onChanged;
  final void Function()? onPressed;

  const SearchTextField({
    super.key,
    this.hintText,
    this.onChanged,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty) {
          return 'this field is required!';
        }
        return null;
      },
      onChanged: onChanged,
      style: TextStyle(fontSize: 14, color: Colors.white),
      decoration: InputDecoration(
        suffixIcon: IconButton(icon: Icon(Icons.close), onPressed: onPressed),
        filled: true,
        fillColor: const Color.fromARGB(255, 73, 73, 73),
        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade600),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 0),
          borderRadius: BorderRadius.circular(10), // Add this
        ),
        errorStyle: TextStyle(color: Colors.orange, fontSize: 14),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 0),
          borderRadius: BorderRadius.circular(10), // Add this
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 0),
          borderRadius: BorderRadius.circular(10), // Add this
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 0),
          borderRadius: BorderRadius.circular(10), // Add this
        ),
      ),
    );
  }
}
