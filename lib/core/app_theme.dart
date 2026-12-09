import 'package:flutter/material.dart';

ThemeData getAppTheme({
  required ColorScheme? colorScheme,
  required Brightness brightness,
  bool isPureBlack = false,
  bool isCatppuccin = false,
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
    colorScheme: isCatppuccin
        ? catppuccinMocha
        : isPureBlack
        ? colorScheme?.copyWith(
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

const catppuccinMocha = ColorScheme.dark(
  // Primary Colors
  primary: Color(0xFFCBA6F7), // Mauve
  onPrimary: Color(0xFF313244), // Surface 0
  primaryContainer: Color(0xFF655980), // Mauve-34% + Surface 0
  onPrimaryContainer: Color(0xFFCBA6F7), // Mauve

  // Secondary Colors
  secondary: Color(0xFFF5C2E7), // Pink
  onSecondary: Color(0xFF313244), // Surface 0
  secondaryContainer: Color(0xFFF5C2E7), // Pink-34% + Surface 0 
  onSecondaryContainer: Color(0xFFF5C2E7), // Pink

  // Tertiary Colors
  tertiary: Color(0xFF89B4FA), // Blue
  onTertiary: Color(0xFF313244), // Surface 0
  tertiaryContainer: Color(0xFF4F5E81), // Blue-34% + Surface 0
  onTertiaryContainer: Color(0xFF89B4FA), // Blue

  // Error Colors
  error: Color(0xFFF38BA8), // Red
  onError: Color(0xFF313244), // Surface 0
  errorContainer: Color(0xFF725066), // Red-34% + Surface 0
  onErrorContainer: Color(0xFFF38BA8), // Red

  // Basic Surface Colors
  surface: Color(0xFF1E1E2E), // (Background) Base
  onSurface: Color(0xFFCDD6F4), // (Main-text) Text
  onSurfaceVariant: Color(0xFFBAC2DE), // (Icon & Subtext) Subtext 1

  // Surface Level Colors
  surfaceContainerLowest: Color(0xFF11111B), // Crust
  surfaceContainerLow: Color(0xFF181825), // Mantle
  surfaceContainer: Color(0xFF1E1E2E), // Base
  surfaceContainerHigh: Color(0xFF313244), // Surface 0
  surfaceContainerHighest: Color(0xFF45475A), // Surface 1

  // Outline Colors
  outline: Color(0xFF585b70), // Surface 2
  outlineVariant: Color(0xFF313244), // Surface 0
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
  catppuccin;

  ThemeMode toThemeMode() {
    return switch (this) {
      EmoticThemeMode.system => ThemeMode.system,
      EmoticThemeMode.light => ThemeMode.light,
      EmoticThemeMode.dark || EmoticThemeMode.black || EmoticThemeMode.catppuccin => ThemeMode.dark,
    };
  }

  bool get isPureBlack {
    return this == EmoticThemeMode.black ? true : false;
  }
  bool get isCatppuccin => this == EmoticThemeMode.catppuccin;
}
