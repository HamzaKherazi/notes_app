import 'package:flutter/material.dart';
import 'package:my_notes/widgets/custom_search_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    required this.icon,
    required this.onPressed,
  });
  final String title;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: TextStyle(fontSize: 24)),
        const Spacer(),
        CustomSearchIcon(icon: icon, onPressed: onPressed),
      ],
    );
  }
}
