import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
      ),
      scaffoldBackgroundColor: AppColors.surfaceLight,
    );

    return base.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 4,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(120, 54),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  static ThemeData dark() {
    const darkSurface = Color(0xFF121A37);
    const darkScaffold = Color(0xFF0B132B);
    const darkContainer = Color(0xFF1A254D);

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ).copyWith(
      surface: darkSurface,
      onSurface: const Color(0xFFEAF0FF),
      onSurfaceVariant: const Color(0xFFBCC7E3),
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: darkScaffold,
    );

    return base.copyWith(
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Color(0xFFEAF0FF),
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: Color(0xFF162145),
        titleTextStyle: TextStyle(color: Color(0xFFEAF0FF), fontSize: 22, fontWeight: FontWeight.w800),
        contentTextStyle: TextStyle(color: Color(0xFFD3DCF5), fontSize: 16),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: darkContainer,
        labelStyle: const TextStyle(color: Color(0xFFEAF0FF)),
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        filled: true,
        fillColor: darkContainer.withOpacity(0.65),
        labelStyle: const TextStyle(color: Color(0xFFCFD7EE)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkScaffold,
        indicatorColor: AppColors.primary.withOpacity(0.25),
        iconTheme: MaterialStateProperty.resolveWith(
          (states) => IconThemeData(color: states.contains(MaterialState.selected) ? const Color(0xFFEAF0FF) : const Color(0xFF9FB0D8)),
        ),
        labelTextStyle: MaterialStateProperty.resolveWith(
          (states) => TextStyle(
            color: states.contains(MaterialState.selected) ? const Color(0xFFEAF0FF) : const Color(0xFF9FB0D8),
            fontWeight: states.contains(MaterialState.selected) ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

