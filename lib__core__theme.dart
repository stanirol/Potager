import 'package:flutter/material.dart';

class PotagerTheme {
  static const forest = Color(0xFF285343),
      leaf = Color(0xFF527B55),
      cream = Color(0xFFF7F4E9),
      paper = Color(0xFFFFFEFA),
      soil = Color(0xFF654C37),
      terracotta = Color(0xFFC96D46),
      ink = Color(0xFF25352B),
      muted = Color(0xFF5C6A60);
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: forest,
      brightness: Brightness.light,
      primary: forest,
      secondary: terracotta,
      surface: paper,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: cream,
      fontFamily: 'Georgia',
      textTheme: const TextTheme(
        bodyMedium: TextStyle(
          fontFamily: 'sans-serif',
          fontSize: 15,
          color: ink,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'sans-serif',
          fontSize: 16,
          color: ink,
        ),
        labelLarge: TextStyle(
          fontFamily: 'sans-serif',
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        foregroundColor: ink,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: paper,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFE3E5D9)),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        height: 76,
        backgroundColor: paper,
        indicatorColor: Color(0xFFDCE8D8),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(
            fontFamily: 'sans-serif',
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: paper,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFC9D0C3)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 52),
          backgroundColor: forest,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          foregroundColor: forest,
        ),
      ),
    );
  }
}
