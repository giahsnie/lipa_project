import 'package:flutter/material.dart';
import 'package:LIPA/core/theme.dart';

class LipaTheme {
  static const Color lipaMaroon = Color(0xFF800000);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: lipaMaroon,
    colorScheme: ColorScheme.fromSeed(
      seedColor: lipaMaroon,
      primary: lipaMaroon,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: lipaMaroon,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: lipaMaroon,
    colorScheme: ColorScheme.fromSeed(
      seedColor: lipaMaroon,
      primary: lipaMaroon,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A1A1A),
      foregroundColor: Colors.white,
    ),
  );
}