import 'package:flutter/material.dart';

// Glassmorphism Tokens - Premium
const kGlassOpacity = 0.12;
const kGlassBlur = 16.0;
const kGlassBorderWidth = 1.0;
const kGlassBorderColor = Color(0x22FFFFFF);

// Neumorphism Tokens - Premium Light
const kNeuLightBg = Color(0xFFE6E9EF);
const kNeuShadowLight = Color(0xFFFFFFFF);
const kNeuShadowDark = Color(0xFFD1D9E6);
const kNeuBlurRadius = 12.0;
const kNeuSpreadRadius = 1.0;
const kNeuBorderRadius = 24.0;

// Neumorphism Tokens - Premium Dark
const kNeuDarkBg = Color(0xFF1E2128); // Deep charcoal
const kNeuDarkShadowLight = Color(0xFF282C36);
const kNeuDarkShadowDark = Color(0xFF14161C);

class AppTheme {
  static const Color defaultSeedColor = Color(0xFF0061A4);

  static ColorScheme getColorScheme(Color seed, Brightness brightness) {
    return ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      surface: brightness == Brightness.light ? kNeuLightBg : kNeuDarkBg,
    );
  }

  static ColorScheme getDualColorScheme(
    Color primarySeed,
    Color secondarySeed,
    Brightness brightness,
  ) {
    final primaryScheme = ColorScheme.fromSeed(
      seedColor: primarySeed,
      brightness: brightness,
      surface: brightness == Brightness.light ? kNeuLightBg : kNeuDarkBg,
    );
    final secondaryScheme = ColorScheme.fromSeed(
      seedColor: secondarySeed,
      brightness: brightness,
    );

    return primaryScheme.copyWith(
      secondary: secondaryScheme.primary,
      secondaryContainer: secondaryScheme.primaryContainer,
      onSecondary: secondaryScheme.onPrimary,
      onSecondaryContainer: secondaryScheme.onPrimaryContainer,
      tertiary: secondaryScheme.secondary,
      tertiaryContainer: secondaryScheme.secondaryContainer,
    );
  }

  static final Map<int, AppColorScheme> colorSchemes = {
    1: AppColorScheme(name: 'Blue', primary: const Color(0xFF0061A4)),
    2: AppColorScheme(name: 'Purple', primary: const Color(0xFF6750A4)),
    3: AppColorScheme(name: 'Green', primary: const Color(0xFF146B3A)),
    4: AppColorScheme(name: 'Red', primary: const Color(0xFFB3261E)),
    5: AppColorScheme(name: 'Orange', primary: const Color(0xFFC84B00)),
    6: AppColorScheme(name: 'Yellow', primary: const Color(0xFFC58A00)),
    7: AppColorScheme(
      name: 'Blue-Green',
      primary: const Color(0xFF0061A4),
      secondary: const Color(0xFF146B3A),
    ),
    8: AppColorScheme(
      name: 'Blue-Purple',
      primary: const Color(0xFF0061A4),
      secondary: const Color(0xFF6750A4),
    ),
    9: AppColorScheme(
      name: 'Blue-Red',
      primary: const Color(0xFF0061A4),
      secondary: const Color(0xFFB3261E),
    ),
    10: AppColorScheme(
      name: 'Blue-Orange',
      primary: const Color(0xFF0061A4),
      secondary: const Color(0xFFC84B00),
    ),
    11: AppColorScheme(
      name: 'Blue-Yellow',
      primary: const Color(0xFF0061A4),
      secondary: const Color(0xFFC58A00),
    ),
  };

  static ThemeData getTheme(int schemeId, Brightness brightness) {
    final appScheme = colorSchemes[schemeId] ?? colorSchemes[1]!;
    final ColorScheme colorScheme;

    if (appScheme.secondary != null) {
      colorScheme = getDualColorScheme(
        appScheme.primary,
        appScheme.secondary!,
        brightness,
      );
    } else {
      colorScheme = getColorScheme(appScheme.primary, brightness);
    }

    final isDark = brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? kNeuDarkBg : kNeuLightBg,
      fontFamily:
          'Outfit', // A modern font (assuming it's in pubspec or we'll use a fallback)
      appBarTheme: AppBarThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: colorScheme.onSurface, size: 24),
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        color: Colors.transparent,
        margin: EdgeInsets.zero,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? kNeuDarkBg : kNeuLightBg,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
    );
  }
}

class AppColorScheme {
  final String name;
  final Color primary;
  final Color? secondary;

  AppColorScheme({required this.name, required this.primary, this.secondary});
}
