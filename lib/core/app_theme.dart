import 'package:flutter/material.dart';

ThemeData getAppTheme({
  required ColorScheme? colorScheme,
  required Brightness brightness,
  bool isPureBlack = false,
  bool isCatppuccinLatte = false,
  bool isCatppuccinFrappe = false,
  bool isCatppuccinMacchiato = false,
  bool isCatppuccin = false,
  bool isEverforest = false,
  bool isEverforestLight = false,
  bool isEverforestBlack = false,
}) {
  return ThemeData(
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        // Set the predictive back transitions for Android.
        TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
      },
    ),
    fontFamily: "Noto Sans",
    fontFamilyFallback: const [
      "sans-serif",
      "Roboto",
    ],
    useMaterial3: true,
    colorScheme: isCatppuccinLatte ? catppuccinLatte : isCatppuccinFrappe ? catppuccinFrappe : isCatppuccinMacchiato ? catppuccinMacchiato : isCatppuccin ? catppuccinMocha : isEverforestLight ? everforestLight : isEverforest ? everforestDark : isEverforestBlack ? everforestBlack : isPureBlack ? colorScheme?.copyWith(
            surface: Colors.black,
            surfaceContainer: _pureBlackSurface, // Context menu background
            surfaceContainerLow:
                _pureBlackSurface, // Left drawer, bottom sheet background
            surfaceContainerHigh: _pureBlackSurface,
            surfaceContainerHighest: _pureBlackSurface,
            surfaceContainerLowest: _pureBlackSurface,
          )
        : colorScheme,
    brightness: brightness,
  );
}

const catppuccinLatte = ColorScheme.light(
  // Primary Colors ~ Latte
  primary: Color(0xFF8839EF), // Mauve
  onPrimary: Color(0xFFEFF1F5), // Base
  primaryContainer: Color(0xFFC6AEEF), // Mauve-34% + Mantle
  onPrimaryContainer: Color(0xFF8839EF), // Mauve

  // Secondary Colors ~ Latte
  secondary: Color(0xFFEA76CB), // Pink
  onSecondary: Color(0xFFEFF1F5), // Base
  secondaryContainer: Color(0xFFE7C2E3), // Pink-34% + Mantle
  onSecondaryContainer: Color(0xFFEA76CB), // Pink

  // Tertiary Colors ~ Latte
  tertiary: Color(0xFF1E66F5), // Blue
  onTertiary: Color(0xFFEFF1F5), // Base
  tertiaryContainer: Color(0xFFA3BDF1), // Blue-34% + Mantle
  onTertiaryContainer: Color(0xFF1E66F5), // Blue

  // Error Colors ~ Latte
  error: Color(0xFFD20F39), // Red
  onError: Color(0xFFEFF1F5), // Base
  errorContainer: Color(0xFFDF9FB2), // Red-34% + Mantle
  onErrorContainer: Color(0xFFD20F39), // Red

  // Basic Surface Colors ~ Latte
  surface: Color(0xFFEFF1F5), // (Background) Base
  onSurface: Color(0xFF4C4F69), // (Main-text) Text
  onSurfaceVariant: Color(0xFF5C5F77), // (Icon & Subtext) Subtext 1

  // Surface Level Colors ~ Latte
  surfaceContainerLowest: Color(0xFFEFF1F5), // Base
  surfaceContainerLow: Color(0xFFE6E9EF), // Mantle
  surfaceContainer: Color(0xFFDCE0E8), // Crust
  surfaceContainerHigh: Color(0xFFCCD0DA), // Surface 0
  surfaceContainerHighest: Color(0xFFBCC0CC), // Surface 1

  // Outline Colors ~ Latte
  outline: Color(0xFFACB0BE), // Surface 2
  outlineVariant: Color(0xFFCCD0DA), // Surface 0
);

const catppuccinFrappe = ColorScheme.dark(
  // Primary Colors ~ Frappe
  primary: Color(0xFFCA9EE6), // Mauve
  onPrimary: Color(0xFF414559), // Surface 0
  primaryContainer: Color(0xFF6F6389), // Mauve-34% + Surface 0
  onPrimaryContainer: Color(0xFFCA9EE6), // Mauve

  // Secondary Colors ~ Frappe
  secondary: Color(0xFFF4B8E4), // Pink
  onSecondary: Color(0xFF414559), // Surface 0
  secondaryContainer: Color(0xFF7D6C88), // Pink-34% + Surface 0
  onSecondaryContainer: Color(0xFFF4B8E4), // Pink

  // Tertiary Colors ~ Frappe
  tertiary: Color(0xFF8CAAEE), // Blue
  onTertiary: Color(0xFF414559), // Surface 0
  tertiaryContainer: Color(0xFF5A678B), // Blue-34% + Surface 0
  onTertiaryContainer: Color(0xFF8CAAEE), // Blue

  // Error Colors ~ Frappe
  error: Color(0xFFE78284), // Red
  onError: Color(0xFF414559), // Surface 0
  errorContainer: Color(0xFF795A68), // Red-34% + Surface 0
  onErrorContainer: Color(0xFFE78284), // Red

  // Basic Surface Colors ~ Frappe
  surface: Color(0xFF303446), // (Background) Base
  onSurface: Color(0xFFC6D0F5), // (Main-text) Text
  onSurfaceVariant: Color(0xFFB5BFE2), // (Icon & Subtext) Subtext 1

  // Surface Level Colors ~ Frappe
  surfaceContainerLowest: Color(0xFF232634), // Crust
  surfaceContainerLow: Color(0xFF292C3C), // Mantle
  surfaceContainer: Color(0xFF303446), // Base
  surfaceContainerHigh: Color(0xFF414559), // Surface 0
  surfaceContainerHighest: Color(0xFF51576D), // Surface 1

  // Outline Colors ~ Frappe
  outline: Color(0xFF626880), // Surface 2
  outlineVariant: Color(0xFF414559), // Surface 0
);

const catppuccinMacchiato = ColorScheme.dark(
  // Primary Colors ~ Macchiato
  primary: Color(0xFFC6A0F6), // Mauve
  onPrimary: Color(0xFF363A4F), // Surface 0
  primaryContainer: Color(0xFF675C87), // Mauve-34% + Surface 0
  onPrimaryContainer: Color(0xFFC6A0F6), // Mauve

  // Secondary Colors ~ Macchiato
  secondary: Color(0xFFF5BDE6), // Pink
  onSecondary: Color(0xFF363A4F), // Surface 0
  secondaryContainer: Color(0xFF766682), // Pink-34% + Surface 0
  onSecondaryContainer: Color(0xFFF5BDE6), // Pink

  // Tertiary Colors ~ Macchiato
  tertiary: Color(0xFF8AADF4), // Blue
  onTertiary: Color(0xFF363A4F), // Surface 0
  tertiaryContainer: Color(0xFF526187), // Blue-34% + Surface 0
  onTertiaryContainer: Color(0xFF8AADF4), // Blue

  // Error Colors ~ Macchiato
  error: Color(0xFFED8796), // Red
  onError: Color(0xFF363A4F), // Surface 0
  errorContainer: Color(0xFF745467), // Red-34% + Surface 0
  onErrorContainer: Color(0xFFED8796), // Red

  // Basic Surface Colors ~ Macchiato
  surface: Color(0xFF24273A), // (Background) Base
  onSurface: Color(0xFFCAD3F5), // (Main-text) Text
  onSurfaceVariant: Color(0xFFB8C0E0), // (Icon & Subtext) Subtext 1

  // Surface Level Colors ~ Macchiato
  surfaceContainerLowest: Color(0xFF181926), // Crust
  surfaceContainerLow: Color(0xFF1E2030), // Mantle
  surfaceContainer: Color(0xFF24273A), // Base
  surfaceContainerHigh: Color(0xFF363A4F), // Surface 0
  surfaceContainerHighest: Color(0xFF494D64), // Surface 1

  // Outline Colors ~ Macchiato
  outline: Color(0xFF5B6078), // Surface 2
  outlineVariant: Color(0xFF363A4F), // Surface 0
);

const catppuccinMocha = ColorScheme.dark(
  // Primary Colors ~ Mocha
  primary: Color(0xFFCBA6F7), // Mauve
  onPrimary: Color(0xFF313244), // Surface 0
  primaryContainer: Color(0xFF655980), // Mauve-34% + Surface 0
  onPrimaryContainer: Color(0xFFCBA6F7), // Mauve

  // Secondary Colors ~ Mocha
  secondary: Color(0xFFF5C2E7), // Pink
  onSecondary: Color(0xFF313244), // Surface 0
  secondaryContainer: Color(0xFF73637B), // Pink-34% + Surface 0 
  onSecondaryContainer: Color(0xFFF5C2E7), // Pink

  // Tertiary Colors ~ Mocha
  tertiary: Color(0xFF89B4FA), // Blue
  onTertiary: Color(0xFF313244), // Surface 0
  tertiaryContainer: Color(0xFF4F5E81), // Blue-34% + Surface 0
  onTertiaryContainer: Color(0xFF89B4FA), // Blue

  // Error Colors ~ Mocha
  error: Color(0xFFF38BA8), // Red
  onError: Color(0xFF313244), // Surface 0
  errorContainer: Color(0xFF725066), // Red-34% + Surface 0
  onErrorContainer: Color(0xFFF38BA8), // Red

  // Basic Surface Colors ~ Mocha
  surface: Color(0xFF1E1E2E), // (Background) Base
  onSurface: Color(0xFFCDD6F4), // (Main-text) Text
  onSurfaceVariant: Color(0xFFBAC2DE), // (Icon & Subtext) Subtext 1

  // Surface Level Colors ~ Mocha
  surfaceContainerLowest: Color(0xFF11111B), // Crust
  surfaceContainerLow: Color(0xFF181825), // Mantle
  surfaceContainer: Color(0xFF1E1E2E), // Base
  surfaceContainerHigh: Color(0xFF313244), // Surface 0
  surfaceContainerHighest: Color(0xFF45475A), // Surface 1

  // Outline Colors ~ Mocha
  outline: Color(0xFF585b70), // Surface 2
  outlineVariant: Color(0xFF313244), // Surface 0
);

const everforestLight = ColorScheme.light(
  // Primary Colors ~ Everforest Light
  primary: Color(0xFF8DA101), // Green
  onPrimary: Color(0xFFFDF6E3), // Background 0
  primaryContainer: Color(0x80CFD68C), // Green-34% + Background Green × 50% Opacity
  onPrimaryContainer: Color(0xFF8DA101), // Green

  // Secondary Colors ~ Everforest Light
  secondary: Color(0xFF35A77C), // Aqua
  onSecondary: Color(0xFFFDF6E3), // Background 0
  secondaryContainer: Color(0x80B1D8B5), // Aqua-34% + Background Green × 50% Opacity
  onSecondaryContainer: Color(0xFF35A77C), // Aqua

  // Tertiary Colors ~ Everforest Light
  tertiary: Color(0xFFDFA000), // Yellow
  onTertiary: Color(0xFFFDF6E3), // Background 0
  tertiaryContainer: Color(0x80EAD68B), // Yellow-34% + Background Green × 50% Opacity
  onTertiaryContainer: Color(0xFFDFA000), // Yellow

  // Error Colors ~ Everforest Light
  error: Color(0xFFF85552), // Red
  onError: Color(0xFFFDF6E3), // Background 0
  errorContainer: Color(0x80F3BCA7), // Red-34% + Background Green × 50% Opacity
  onErrorContainer: Color(0xFFF85552), // Red

  // Basic Surface Colors ~ Everforest Light
  surface: Color(0xFFFDF6E3), // (Background) Background 0
  onSurface: Color(0xFF5C6A72), // (Main-text) Foreground
  onSurfaceVariant: Color(0xFF5C6A72), // (Icon & Subtext) Foreground

  // Surface Level Colors ~ Everforest Light
  surfaceContainerLowest: Color(0xFFFDF6E3), // Background 0
  surfaceContainerLow: Color(0xFFF4F0D9), // Background 1
  surfaceContainer: Color(0xFFEFEBD4), // Background 2
  surfaceContainerHigh: Color(0xFFE0DCC7), // Background 4
  surfaceContainerHighest: Color(0xFFBDC3AF), // Background 5

  // Outline Colors ~ Everforest Light
  outline: Color(0xFF829181), // Grey 2
  outlineVariant: Color(0xFFA6B0A0), // Grey 0
);

const everforestDark = ColorScheme.dark(
  // Primary Colors ~ Everforest Dark
  primary: Color(0xFFA7C080), // Green
  onPrimary: Color(0xFF2D353B), // Background 0
  primaryContainer: Color(0xFF425047), // Background Green
  onPrimaryContainer: Color(0xFFA7C080), // Green

  // Secondary Colors ~ Everforest Dark
  secondary: Color(0xFF83C092), // Aqua
  onSecondary: Color(0xFF2D353B), // Background 0
  secondaryContainer: Color(0xFF425047), // Background Green
  onSecondaryContainer: Color(0xFF83C092), // Aqua

  // Tertiary Colors ~ Everforest Dark
  tertiary: Color(0xFFDBBC7F), // Yellow
  onTertiary: Color(0xFF2D353B), // Background 0
  tertiaryContainer: Color(0xFF4D4C43), // Background Yellow
  onTertiaryContainer: Color(0xFFDBBC7F), // Yellow

  // Error Colors ~ Everforest Dark
  error: Color(0xFFE67E80), // Red
  onError: Color(0xFF2D353B), // Background 0
  errorContainer: Color(0xFF514045), // Background Red
  onErrorContainer: Color(0xFFE67E80), // Red

  // Basic Surface Colors ~ Everforest Dark
  surface: Color(0xFF2D353B), // (Background) Background 0
  onSurface: Color(0xFFD3C6AA), // (Main-text) Foreground
  onSurfaceVariant: Color(0xFFD3C6AA), // (Icon & Subtext) Foreground

  // Surface Level Colors ~ Everforest Dark
  surfaceContainerLowest: Color(0xFF2D353B), // Background 0
  surfaceContainerLow: Color(0xFF343F44), // Background 1
  surfaceContainer: Color(0xFF3D484D), // Background 2
  surfaceContainerHigh: Color(0xFF4F585E), // Background 4
  surfaceContainerHighest: Color(0xFF56635F), // Background 5

  // Outline Colors ~ Everforest Dark
  outline: Color(0xFF9DA9A0), // Grey 2
  outlineVariant: Color(0xFF7A8478), // Grey 0
);

final everforestBlack = everforestDark.copyWith(
            surface: Colors.black,
            surfaceContainer: _pureBlackSurface, // Context menu background
            surfaceContainerLow:
                _pureBlackSurface, // Left drawer, bottom sheet background
            surfaceContainerHigh: _pureBlackSurface,
            surfaceContainerHighest: _pureBlackSurface,
            surfaceContainerLowest: _pureBlackSurface,
            // Outline Colors ~ Everforest Black
            outline: Color(0xFF7A8478), // Grey 0
            outlineVariant: Color(0xFF56635F), // Background 5
);

final _pureBlackSurface = Color.lerp(
  Colors.grey.shade900,
  Colors.black,
  0.8,
);

enum EmoticThemeMode {
  system,
  light,
  dark,
  black,
  catppuccin,
  catppuccinLatte,
  catppuccinFrappe,
  catppuccinMacchiato,
  everforest,
  everforestLight,
  everforestBlack;

  ThemeMode toThemeMode() {
    return switch (this) {
      EmoticThemeMode.system => ThemeMode.system,
      EmoticThemeMode.light || EmoticThemeMode.catppuccinLatte || EmoticThemeMode.everforestLight => ThemeMode.light,
      EmoticThemeMode.dark || EmoticThemeMode.black || EmoticThemeMode.catppuccin || EmoticThemeMode.catppuccinFrappe || EmoticThemeMode.catppuccinMacchiato || EmoticThemeMode.everforest || EmoticThemeMode.everforestBlack => ThemeMode.dark,
    };
  }

  bool get isPureBlack {
    return this == EmoticThemeMode.black ? true : false;
  }
  bool get isCatppuccinLatte => this == EmoticThemeMode.catppuccinLatte;
  bool get isCatppuccinFrappe => this == EmoticThemeMode.catppuccinFrappe;
  bool get isCatppuccinMacchiato => this == EmoticThemeMode.catppuccinMacchiato;
  bool get isCatppuccin => this == EmoticThemeMode.catppuccin;
  bool get isEverforest => this == EmoticThemeMode.everforest;
  bool get isEverforestLight => this == EmoticThemeMode.everforestLight;
  bool get isEverforestBlack => this == EmoticThemeMode.everforestBlack;
}
