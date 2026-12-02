import 'package:flutter/material.dart';

/// Restrained ink-and-parchment palette for a historical training app.
abstract final class AppTheme {
  static const Color ink = Color(0xFF1C2B24);
  static const Color forest = Color(0xFF2C4A3E);
  static const Color parchment = Color(0xFFF6F0E4);
  static const Color rust = Color(0xFF8A3B2A);

  /// Discreet yellow fill for the AI-generated label in both themes.
  static const Color aiLabelFill = Color(0xFFFFF6D5);

  /// Ink color that stays readable on a filled panel in both themes.
  /// Light fills such as parchment always get dark ink, even in dark mode.
  static Color contrastingInk(Color fill, {Color behind = parchment}) {
    final bg = Color.alphaBlend(fill, behind);
    return bg.computeLuminance() > 0.45 ? ink : parchment;
  }

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: forest,
      brightness: Brightness.light,
      surface: parchment,
      primary: forest,
    );
    return _base(scheme, parchment);
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: forest,
      brightness: Brightness.dark,
    );
    return _base(scheme, const Color(0xFF121A17));
  }

  static ThemeData _base(ColorScheme scheme, Color scaffold) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: scheme.primaryContainer,
        backgroundColor: scheme.surface,
      ),
      chipTheme: ChipThemeData(
        selectedColor: scheme.primaryContainer,
        side: BorderSide(color: scheme.outlineVariant),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
    );
  }
}
