import 'package:material_ui/material_ui.dart';

// Keeps the BiteBook colors and text styles together.
class AppTheme {
  static ThemeData get light {
    const vanilla = Color(0xFFFFFDF5);
    const honey = Color(0xFFF7E8C3);
    const cinnamon = Color(0xFF8C4A27);
    const cinnamonLight = Color(0xFFA85A32);
    const espresso = Color(0xFF2C1810);
    const mutedBrown = Color(0xFF6D4C3D);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: cinnamon,
      surface: vanilla,
      primary: cinnamon,
      secondary: cinnamonLight,
    ).copyWith(onSurface: espresso, onSurfaceVariant: mutedBrown);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: espresso,
          fontSize: 32,
          fontWeight: FontWeight.w800,
          height: 1.2,
        ),
        headlineMedium: TextStyle(
          color: espresso,
          fontSize: 28,
          fontWeight: FontWeight.w800,
          height: 1.25,
        ),
        headlineSmall: TextStyle(
          color: espresso,
          fontSize: 24,
          fontWeight: FontWeight.w800,
          height: 1.3,
        ),
        titleLarge: TextStyle(
          color: espresso,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          height: 1.3,
        ),
        titleMedium: TextStyle(
          color: espresso,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.35,
        ),
        titleSmall: TextStyle(
          color: mutedBrown,
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1.4,
        ),
        bodyLarge: TextStyle(
          color: espresso,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: espresso,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 1.5,
        ),
        bodySmall: TextStyle(
          color: mutedBrown,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          color: cinnamon,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        labelMedium: TextStyle(
          color: mutedBrown,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: TextStyle(
          color: mutedBrown,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
      scaffoldBackgroundColor: vanilla,
      appBarTheme: const AppBarTheme(
        backgroundColor: vanilla,
        foregroundColor: cinnamon,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: cinnamon,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: vanilla,
        selectedItemColor: cinnamon,
        unselectedItemColor: mutedBrown,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: honey,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE7D3B0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE7D3B0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: cinnamon, width: 1.5),
        ),
      ),
    );
  }
}
