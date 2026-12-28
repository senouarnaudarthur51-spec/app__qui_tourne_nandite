import'package:flutter/material.dart';

abstract class ThemePerso {
  // Mode clair
  static final ThemeData modeClair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: Colors.brown,
      primary: Colors.brown,
      onPrimary: Colors.white,
      secondary: Colors.amber,
      tertiary: Colors.teal,
    ),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.brown,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );

  // Mode sombre
  static final ThemeData modesombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: Colors.brown,
      primary: Colors.brown.shade300,
      onPrimary: Colors.black,
      secondary: Colors.deepOrange,
      tertiary: Colors.amber,
      error: Colors.red,
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.brown.shade700,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
}