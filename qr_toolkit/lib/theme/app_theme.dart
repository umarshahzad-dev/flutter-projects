import 'package:material_ui/material_ui.dart';

class AppTheme {
  // Custom brand colors
  static const Color brandIndigo = Color(0xFF6366F1);

  static ThemeData lightTheme() {
    final ColorScheme lightScheme = ColorScheme.fromSeed(
      seedColor: brandIndigo,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: lightScheme,
      scaffoldBackgroundColor: const Color(0xFFF8F9FA), // Very light grey
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    final ColorScheme darkScheme = ColorScheme.fromSeed(
      seedColor: brandIndigo,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: darkScheme,
      scaffoldBackgroundColor: const Color(0xFF09090B), // Near black
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF18181B),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF18181B),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF27272A)),
        ),
      ),
    );
  }
}
