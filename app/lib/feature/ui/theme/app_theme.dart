import 'package:flutter/material.dart';

ThemeData appTheme() {
  const mintDark = Color(0xFF19D4B6);
  const surface = Color(0xFFF6FAF9);

  final base = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: mintDark),
    useMaterial3: true,
  );

  return base.copyWith(
    scaffoldBackgroundColor: surface,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(backgroundColor: mintDark),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFEFF4F3),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      floatingLabelBehavior: FloatingLabelBehavior.always,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );
}
