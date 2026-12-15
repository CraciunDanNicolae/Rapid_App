import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class RapidColors {
  // Culori primare FC Rapid București
  static const Color bordeaux = Color(0xFF8C1523);
  static const Color bordeauxDark = Color(0xFF5C0F18);
  static const Color bordeauxLight = Color(0xFFB52A3C);

  // Culori secundare
  static const Color alb = Color(0xFFFFFFFF);
  static const Color albCalm = Color(0xFFF5F0F1);
  static const Color auriu = Color(0xFFC8A84B);

  // Suprafețe / fundal
  static const Color fundal = Color(0xFF1A0810);
  static const Color suprafata = Color(0xFF2D1018);
  static const Color suprafataRidicata = Color(0xFF3E1520);

  // Text
  static const Color textPeIntunecat = Color(0xFFF5F0F1);
  static const Color textPeDeschis = Color(0xFF1A0810);
  static const Color textMuted = Color(0xFFBFADB0);
}

abstract final class RapidTheme {
  static TextTheme _buildTextTheme(TextTheme base) {
    // Bebas Neue – font condensat, bold, specific echipelor de fotbal
    // Oswald – font atletic pentru corp de text
    return base.copyWith(
      displayLarge: GoogleFonts.bebasNeue(
        fontSize: 72,
        fontWeight: FontWeight.w400,
        color: RapidColors.alb,
        letterSpacing: 2,
      ),
      displayMedium: GoogleFonts.bebasNeue(
        fontSize: 56,
        fontWeight: FontWeight.w400,
        color: RapidColors.alb,
        letterSpacing: 1.5,
      ),
      displaySmall: GoogleFonts.bebasNeue(
        fontSize: 44,
        fontWeight: FontWeight.w400,
        color: RapidColors.alb,
        letterSpacing: 1,
      ),
      headlineLarge: GoogleFonts.bebasNeue(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: RapidColors.alb,
        letterSpacing: 1,
      ),
      headlineMedium: GoogleFonts.bebasNeue(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        color: RapidColors.alb,
        letterSpacing: 0.5,
      ),
      headlineSmall: GoogleFonts.bebasNeue(
        fontSize: 22,
        fontWeight: FontWeight.w400,
        color: RapidColors.alb,
      ),
      titleLarge: GoogleFonts.oswald(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: RapidColors.alb,
        letterSpacing: 0.5,
      ),
      titleMedium: GoogleFonts.oswald(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: RapidColors.alb,
        letterSpacing: 0.3,
      ),
      titleSmall: GoogleFonts.oswald(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: RapidColors.textMuted,
      ),
      bodyLarge: GoogleFonts.oswald(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: RapidColors.textPeIntunecat,
      ),
      bodyMedium: GoogleFonts.oswald(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: RapidColors.textPeIntunecat,
      ),
      bodySmall: GoogleFonts.oswald(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: RapidColors.textMuted,
      ),
      labelLarge: GoogleFonts.oswald(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: RapidColors.alb,
        letterSpacing: 1,
      ),
      labelMedium: GoogleFonts.oswald(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: RapidColors.alb,
        letterSpacing: 0.8,
      ),
      labelSmall: GoogleFonts.oswald(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: RapidColors.textMuted,
        letterSpacing: 0.5,
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: RapidColors.bordeaux,
      onPrimary: RapidColors.alb,
      primaryContainer: RapidColors.bordeauxDark,
      onPrimaryContainer: RapidColors.albCalm,
      secondary: RapidColors.auriu,
      onSecondary: RapidColors.textPeDeschis,
      secondaryContainer: Color(0xFF5C4A1A),
      onSecondaryContainer: RapidColors.auriu,
      tertiary: RapidColors.bordeauxLight,
      onTertiary: RapidColors.alb,
      tertiaryContainer: RapidColors.suprafataRidicata,
      onTertiaryContainer: RapidColors.albCalm,
      error: Color(0xFFCF6679),
      onError: RapidColors.alb,
      errorContainer: Color(0xFF8C1523),
      onErrorContainer: RapidColors.albCalm,
      surface: RapidColors.suprafata,
      onSurface: RapidColors.textPeIntunecat,
      surfaceContainerHighest: RapidColors.suprafataRidicata,
      onSurfaceVariant: RapidColors.textMuted,
      outline: RapidColors.bordeauxLight,
      outlineVariant: RapidColors.suprafataRidicata,
      shadow: Colors.black,
      scrim: Colors.black54,
      inverseSurface: RapidColors.albCalm,
      onInverseSurface: RapidColors.textPeDeschis,
      inversePrimary: RapidColors.bordeaux,
    );

    final base = ThemeData(colorScheme: colorScheme);

    return base.copyWith(
      scaffoldBackgroundColor: RapidColors.fundal,
      textTheme: _buildTextTheme(base.textTheme),
      primaryTextTheme: _buildTextTheme(base.primaryTextTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: RapidColors.bordeauxDark,
        foregroundColor: RapidColors.alb,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.bebasNeue(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: RapidColors.alb,
          letterSpacing: 2,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: RapidColors.bordeaux,
          foregroundColor: RapidColors.alb,
          textStyle: GoogleFonts.oswald(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: RapidColors.auriu,
          side: BorderSide(color: RapidColors.auriu, width: 1.5),
          textStyle: GoogleFonts.oswald(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      cardTheme: CardThemeData(
        color: RapidColors.suprafata,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: RapidColors.suprafataRidicata, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: RapidColors.suprafata,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: RapidColors.suprafataRidicata),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: RapidColors.suprafataRidicata),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: RapidColors.bordeaux, width: 2),
        ),
        labelStyle: GoogleFonts.oswald(color: RapidColors.textMuted),
        hintStyle: GoogleFonts.oswald(color: RapidColors.textMuted),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: RapidColors.bordeauxDark,
        selectedItemColor: RapidColors.auriu,
        unselectedItemColor: RapidColors.textMuted,
        selectedLabelStyle: GoogleFonts.oswald(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.oswald(fontSize: 12),
      ),
      dividerTheme: DividerThemeData(
        color: RapidColors.suprafataRidicata,
        thickness: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: RapidColors.suprafataRidicata,
        labelStyle: GoogleFonts.oswald(
          color: RapidColors.textPeIntunecat,
          fontSize: 12,
        ),
        selectedColor: RapidColors.bordeaux,
      ),
    );
  }
}
