
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      colorSchemeSeed: const Color(0xFF6C6CF5),
      fontFamily: 'Roboto',
    );
  }
}
