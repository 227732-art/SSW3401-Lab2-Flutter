import 'package:flutter/material.dart';

class AppStyles {
  static const Color primary = Color(0xFF526400);
  static const Color background = Color(0xFFF0EFF5);
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF333333);
  static const Color textMuted = Colors.black54;

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: textDark,
  );

  static TextStyle cardTitle = sectionTitle.copyWith(fontSize: 17);
}