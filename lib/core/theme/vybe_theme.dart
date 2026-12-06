import 'package:flutter/material.dart';

class VybeColors {
  static const background = Color(0xFF090A10);
  static const surface = Color(0xFF12141D);
  static const elevated = Color(0xFF1A1D29);
  static const line = Color(0xFF292C39);
  static const text = Color(0xFFF4F3FA);
  static const muted = Color(0xFF9295A7);
  static const violet = Color(0xFF9B7BFF);
  static const coral = Color(0xFFFF806F);
  static const mint = Color(0xFF6DE0C0);
}

class VybeTheme {
  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: VybeColors.violet,
      brightness: Brightness.dark,
      surface: VybeColors.surface,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: VybeColors.background,
      dividerColor: VybeColors.line,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -1.2, color: VybeColors.text),
        headlineMedium: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, letterSpacing: -0.7, color: VybeColors.text),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: VybeColors.text),
        titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: VybeColors.text),
        bodyLarge: TextStyle(fontSize: 15, height: 1.5, color: VybeColors.text),
        bodyMedium: TextStyle(fontSize: 13, height: 1.45, color: VybeColors.muted),
        labelLarge: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: VybeColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VybeColors.surface,
        hintStyle: const TextStyle(color: VybeColors.muted),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: VybeColors.violet)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: VybeColors.elevated,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
