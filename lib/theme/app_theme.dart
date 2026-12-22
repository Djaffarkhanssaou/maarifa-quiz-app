import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Couleurs du drapeau des Comores
  static const Color comorBlue   = Color(0xFF3A75C4);
  static const Color comorGreen  = Color(0xFF009A44);
  static const Color comorYellow = Color(0xFFFCD116);
  static const Color comorRed    = Color(0xFFCE1126);
  static const Color comorWhite  = Color(0xFFFFFFFF);

  // Fond application (bleu sombre inspiré du bleu comorien)
  static const Color bgPrimary   = Color(0xFF0A1628);
  static const Color bgNavy      = Color(0xFF0D1F3C);
  static const Color bgCard      = Color(0xFF122040);
  static const Color bgLight     = Color(0xFF1A2E55);
  static const Color bgSurface   = Color(0xFF1E3560);

  // Textes
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0C4DE);
  static const Color textMuted     = Color(0xFF6B8CAE);
  static const Color divider       = Color(0xFF1E3560);

  // Accents
  static const Color accentGold   = Color(0xFFFCD116);
  static const Color accentGreen  = Color(0xFF00C853);
  static const Color accentRed    = Color(0xFFCE1126);
  static const Color accentBlue   = Color(0xFF3A75C4);
  static const Color accentOrange = Color(0xFFFF6D00);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: comorBlue,
        secondary: comorGreen,
        tertiary: comorYellow,
        surface: bgCard,
        error: comorRed,
        onPrimary: textPrimary,
        onSurface: textPrimary,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: bgPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(color: textPrimary, fontSize: 18, fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
        iconTheme: IconThemeData(color: textPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: comorBlue,
          foregroundColor: textPrimary,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: const CardTheme(
        color: bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
      ),
    );
  }
}
