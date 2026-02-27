import 'package:flutter/material.dart';

// Glassmorphism Tokens
const kGlassOpacity = 0.15;
const kGlassBlur = 12.0;
const kGlassBorderWidth = 1.2;
const kGlassBorderColor = Color(0x33FFFFFF);

// Neumorphism Tokens - Light
const kNeuLightBg = Color(0xFFE0E5EC);
const kNeuShadowLight = Color(0xFFFFFFFF);
const kNeuShadowDark = Color(0xFFA3B1C6);
const kNeuBlurRadius = 15.0;
const kNeuSpreadRadius = 1.0;
const kNeuBorderRadius = 16.0;

// Neumorphism Tokens - Dark
const kNeuDarkBg = Color(0xFF1E2128);
const kNeuDarkShadowLight = Color(0xFF2A2E38);
const kNeuDarkShadowDark = Color(0xFF14161C);

class AppTheme {
  static const Color defaultSeedColor = Color(0xFF0061A4);

  static ColorScheme getColorScheme(Color seed, Brightness brightness) {
    return ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
  }

  static ColorScheme getDualColorScheme(
    Color primarySeed,
    Color secondarySeed,
    Brightness brightness,
  ) {
    final primaryScheme = ColorScheme.fromSeed(
      seedColor: primarySeed,
      brightness: brightness,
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

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: brightness == Brightness.light
          ? (colorScheme.surface)
          : (colorScheme.surface),
      appBarTheme: AppBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: colorScheme.onSurface),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: Colors.transparent,
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: const StadiumBorder(),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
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
