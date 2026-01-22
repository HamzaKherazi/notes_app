import 'package:flutter/material.dart';

OutlineInputBorder buildBorder({Color? borderColor}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: borderColor ?? Colors.white),
  );
}
