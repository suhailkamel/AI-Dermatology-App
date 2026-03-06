import 'package:flutter/material.dart';

class AppTheme {
  // ===========================================================================
  // Light Theme Colors (الثيم الفاتح)
  // ===========================================================================
  static const Color primaryColor = Color(0xFF2563EB);
  static const Color lightBackgroundColor = Color(0xFFF8FAFC);
  static const Color lightSurfaceColor = Colors.white;
  static const Color lightTextPrimaryColor = Color(0xFF1E293B);
  static const Color lightTextSecondaryColor = Color(0xFF64748B);
  static const Color lightBorderColor = Color(0xFFE2E8F0);

  // ===========================================================================
  // Dark Theme Colors (الثيم الداكن)
  // ===========================================================================
  static const Color darkBackgroundColor = Color(0xFF0F172A); // خلفية داكنة
  static const Color darkSurfaceColor = Color(0xFF1E293B); // لون البطاقات
  static const Color darkTextPrimaryColor = Color(0xFFF1F5F9); // لون النص الأساسي
  static const Color darkTextSecondaryColor = Color(0xFF94A3B8); // لون النص الثانوي
  static const Color darkBorderColor = Color(0xFF334155); // لون الحدود

  // ===========================================================================
  // Shared Colors (ألوان مشتركة)
  // ===========================================================================
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);

  // Spacing & Radius (لا تتغير بين الثيمات)
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;

  // ===========================================================================
  // Text Styles (أنماط النصوص)
  // ===========================================================================
  static TextStyle get headingLarge => const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2);
  static TextStyle get headingMedium => const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3);
  static TextStyle get headingSmall => const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, height: 1.3);
  static TextStyle get bodyLarge => const TextStyle(fontSize: 18, fontWeight: FontWeight.normal, height: 1.4);
  static TextStyle get bodyMedium => const TextStyle(fontSize: 16, fontWeight: FontWeight.normal, height: 1.4);
  static TextStyle get bodySmall => const TextStyle(fontSize: 14, fontWeight: FontWeight.normal, height: 1.4);
  static TextStyle get caption => const TextStyle(fontSize: 12, fontWeight: FontWeight.normal, height: 1.3);

  // ===========================================================================
  // Light Theme Definition (تعريف الثيم الفاتح)
  // ===========================================================================
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: lightBackgroundColor,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: primaryColor,
        surface: lightSurfaceColor,
        background: lightBackgroundColor,
        error: errorColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightBackgroundColor,
        foregroundColor: lightTextPrimaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: TextTheme(
        displayLarge: headingLarge.copyWith(color: lightTextPrimaryColor),
        displayMedium: headingMedium.copyWith(color: lightTextPrimaryColor),
        displaySmall: headingSmall.copyWith(color: lightTextPrimaryColor),
        bodyLarge: bodyLarge.copyWith(color: lightTextPrimaryColor),
        bodyMedium: bodyMedium.copyWith(color: lightTextPrimaryColor),
        bodySmall: bodySmall.copyWith(color: lightTextSecondaryColor),
        labelSmall: caption.copyWith(color: lightTextSecondaryColor),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightSurfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: lightBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: lightBorderColor),
        ),
      ),
      // --- تم الإصلاح هنا ---
      cardTheme: CardThemeData(
        color: lightSurfaceColor,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusM)),
      ),
    );
  }

  // ===========================================================================
  // Dark Theme Definition (تعريف الثيم الداكن)
  // ===========================================================================
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: darkBackgroundColor,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: primaryColor,
        surface: darkSurfaceColor,
        background: darkBackgroundColor,
        error: errorColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackgroundColor,
        foregroundColor: darkTextPrimaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: TextTheme(
        displayLarge: headingLarge.copyWith(color: darkTextPrimaryColor),
        displayMedium: headingMedium.copyWith(color: darkTextPrimaryColor),
        displaySmall: headingSmall.copyWith(color: darkTextPrimaryColor),
        bodyLarge: bodyLarge.copyWith(color: darkTextPrimaryColor),
        bodyMedium: bodyMedium.copyWith(color: darkTextPrimaryColor),
        bodySmall: bodySmall.copyWith(color: darkTextSecondaryColor),
        labelSmall: caption.copyWith(color: darkTextSecondaryColor),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: darkBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusM),
          borderSide: const BorderSide(color: darkBorderColor),
        ),
      ),
      // --- تم الإصلاح هنا ---
      cardTheme: CardThemeData(
        color: darkSurfaceColor,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusM)),
      ),
    );
  }
}
