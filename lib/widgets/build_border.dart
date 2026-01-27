import 'package:flutter/material.dart';

OutlineInputBorder buildBorder({Color? borderColor, double? width}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(
      color: borderColor ?? Colors.white,
      width: width ?? 1,
    ),
  );
}
