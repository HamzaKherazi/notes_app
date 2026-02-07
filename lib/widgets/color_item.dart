import 'package:flutter/material.dart';

class ColorItem extends StatelessWidget {
  const ColorItem({super.key, required this.isSelected, required this.color});

  final Color color;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return isSelected
        ? CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white,
            child: CircleAvatar(radius: 22, backgroundColor: color),
          )
        : CircleAvatar(radius: 20, backgroundColor: color);
  }
}
