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
  onPrimary: Color(0xFF1E1E2E), // Base
  primaryContainer: Color(0xFF7E6C9D), // Mauve + Surface 0
  onPrimaryContainer: Color(0xFFBAC2DE), // Subtext 1

  // Secondary Colors
  secondary: Color(0xFFF5C2E7), // Pink
  onSecondary: Color(0xFF1E1E2E), // Base
  secondaryContainer: Color(0xFF45475A), // Surface 1
  onSecondaryContainer: Color(0xFFF5C2E7), // Pink

  // Tertiary Colors
  tertiary: Color(0xFF89B4FA), // Blue
  onTertiary: Color(0xFF1E1E2E), // Base
  tertiaryContainer: Color(0xFF313244), // Surface 0
  onTertiaryContainer: Color(0xFF89B4FA), // Blue

  // Error Colors
  error: Color(0xFFF38BA8), // Red
  onError: Color(0xFF1E1E2E), // Base

  // Surface Colors
  surface: Color(0xFF1E1E2E), // Base (app bg)
  onSurface: Color(0xFFCDD6F4), // Text (app text)
  onSurfaceVariant: Color(0xFF6C7086), // Overlay 0
  surfaceContainerLowest: Color(0xFF11111B), // Crust
  surfaceContainerLow: Color(0xFF181825), // Mantle
  surfaceContainer: Color(0xFF1E1E2E), // Base
  surfaceContainerHigh: Color(0xFF313244), // Surface 0
  surfaceContainerHighest: Color(0xFF45475A), // Surface 1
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
