import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // The exact colors from your Stitch design
  static const Color brandPrimary = Color(0xFF3525CD);
  static const Color lightBackground = Color(0xFFFCF8FF);
  static const Color lightSurface = Color(0xFFFFFFFF);

  static const Color darkBackground = Color(0xFF13121B);
  static const Color darkSurface = Color(0xFF1B1B24);

  static ThemeData lightTheme() {
    final ColorScheme colorScheme =
        ColorScheme.fromSeed(
          seedColor: brandPrimary,
          brightness: Brightness.light,
        ).copyWith(
          surface: lightSurface,
          onSurface: const Color(0xFF1B1B24),
          outlineVariant: const Color(0xFFC7C4D8),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: lightBackground,

      // Apply the Stitch fonts globally
      textTheme: TextTheme(
        displayMedium: GoogleFonts.wixMadeforDisplay(
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: GoogleFonts.wixMadeforDisplay(
          fontWeight: FontWeight.w600,
        ),
        titleLarge: GoogleFonts.wixMadeforDisplay(fontWeight: FontWeight.w600),
        titleMedium: GoogleFonts.instrumentSans(fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.instrumentSans(fontWeight: FontWeight.w400),
        bodyMedium: GoogleFonts.instrumentSans(fontWeight: FontWeight.w400),
        labelLarge: GoogleFonts.instrumentSans(fontWeight: FontWeight.w600),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: lightSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false, // Stitch left-aligns the logo
      ),

      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            24,
          ), // Stitch uses large rounded corners (lg)
          side: const BorderSide(color: Color(0xFFC7C4D8)), // outline-variant
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }

  static ThemeData darkTheme() {
    final ColorScheme colorScheme =
        ColorScheme.fromSeed(
          seedColor: brandPrimary,
          brightness: Brightness.dark,
        ).copyWith(
          surface: darkSurface,
          onSurface: const Color(0xFFE4E1EE),
          outlineVariant: const Color(0xFF464555),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkBackground,

      textTheme: TextTheme(
        displayMedium: GoogleFonts.wixMadeforDisplay(
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: GoogleFonts.wixMadeforDisplay(
          fontWeight: FontWeight.w600,
        ),
        titleLarge: GoogleFonts.wixMadeforDisplay(fontWeight: FontWeight.w600),
        titleMedium: GoogleFonts.instrumentSans(fontWeight: FontWeight.w600),
        bodyLarge: GoogleFonts.instrumentSans(fontWeight: FontWeight.w400),
        bodyMedium: GoogleFonts.instrumentSans(fontWeight: FontWeight.w400),
        labelLarge: GoogleFonts.instrumentSans(fontWeight: FontWeight.w600),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Color(0xFF464555)),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }
}
