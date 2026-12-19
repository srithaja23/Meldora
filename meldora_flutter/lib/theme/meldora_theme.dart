// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// MELDORA brand palette and Material 3 theme tokens.
class MeldoraColors {
  static const Color navy = Color(0xFF101B35);
  static const Color navyLight = Color(0xFF1A2A52);
  static const Color electricBlue = Color(0xFF356DFF);
  static const Color violet = Color(0xFF8B5CF6);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color background = Color(0xFFF6F8FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE3E8F2);
  static const Color textPrimary = Color(0xFF172033);
  static const Color textSecondary = Color(0xFF5A6782);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, Color(0xFF182952), Color(0xFF233876)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [electricBlue, violet],
  );
}

class MeldoraTheme {
  static ThemeData light() {
    final baseTextTheme = GoogleFonts.interTextTheme();
    final headingStyle = GoogleFonts.plusJakartaSans(
      color: MeldoraColors.textPrimary,
      fontWeight: FontWeight.w700,
    );

    final colorScheme = ColorScheme.fromSeed(
      seedColor: MeldoraColors.electricBlue,
      brightness: Brightness.light,
      primary: MeldoraColors.electricBlue,
      secondary: MeldoraColors.violet,
      tertiary: MeldoraColors.cyan,
      surface: MeldoraColors.surface,
      onSurface: MeldoraColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: MeldoraColors.background,
      textTheme: baseTextTheme.copyWith(
        displaySmall: headingStyle.copyWith(fontSize: 32, letterSpacing: -0.8),
        headlineMedium: headingStyle.copyWith(fontSize: 26, letterSpacing: -0.6),
        headlineSmall: headingStyle.copyWith(fontSize: 22, letterSpacing: -0.4),
        titleLarge: headingStyle.copyWith(fontSize: 18, letterSpacing: -0.2),
        titleMedium: headingStyle.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: MeldoraColors.textPrimary,
          fontSize: 14.5,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: MeldoraColors.textSecondary,
          fontSize: 13.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: MeldoraColors.surface,
        foregroundColor: MeldoraColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: headingStyle.copyWith(fontSize: 18),
      ),
      cardTheme: CardThemeData(
        color: MeldoraColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: MeldoraColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MeldoraColors.background,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: MeldoraColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: MeldoraColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: MeldoraColors.electricBlue,
            width: 1.6,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: MeldoraColors.electricBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: MeldoraColors.navy,
          side: const BorderSide(color: MeldoraColors.border),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: MeldoraColors.border,
        space: 1,
        thickness: 1,
      ),
    );
  }
}
