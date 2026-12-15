import 'package:flutter/material.dart';

/// Fixit design tokens.
///
/// The brand blue is the one the app already used in `common/color_extension.dart`
/// (#045EA7); this file turns those ad-hoc colours into one place the whole app
/// can read, and adds the surfaces, radii and text styles the screens were each
/// inventing for themselves.
class FixitColors {
  FixitColors._();

  static const Color brand = Color(0xFF045EA7);
  static const Color brandDark = Color(0xFF033F70);
  static const Color brandSoft = Color(0xFFE8F1F9);
  static const Color accent = Color(0xFF11B5A4);

  static const Color canvas = Color(0xFFF6F8FB);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE2E8F0);

  static const Color textPrimary = Color(0xFF101828);
  static const Color textSecondary = Color(0xFF5A6472);
  static const Color textMuted = Color(0xFF98A2B3);

  static const Color success = Color(0xFF0F9D58);
  static const Color successSoft = Color(0xFFE6F4EC);
  static const Color warning = Color(0xFFB54708);
  static const Color warningSoft = Color(0xFFFEF3E7);
  static const Color danger = Color(0xFFD92D20);
  static const Color dangerSoft = Color(0xFFFDECEA);
}

class FixitRadius {
  FixitRadius._();
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;
}

class FixitSpace {
  FixitSpace._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

ThemeData buildFixitTheme() {
  final ColorScheme scheme = ColorScheme.fromSeed(
    seedColor: FixitColors.brand,
    brightness: Brightness.light,
  ).copyWith(
    primary: FixitColors.brand,
    onPrimary: Colors.white,
    secondary: FixitColors.accent,
    surface: FixitColors.surface,
    onSurface: FixitColors.textPrimary,
    error: FixitColors.danger,
    outline: FixitColors.border,
  );

  final TextTheme base = Typography.material2021().black.apply(
        bodyColor: FixitColors.textPrimary,
        displayColor: FixitColors.textPrimary,
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: FixitColors.canvas,
    textTheme: base.copyWith(
      headlineSmall: base.headlineSmall?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontSize: 14,
        color: FixitColors.textSecondary,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontSize: 12.5,
        color: FixitColors.textMuted,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: FixitColors.surface,
      foregroundColor: FixitColors.textPrimary,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: FixitColors.textPrimary,
      ),
    ),
    cardTheme: CardTheme(
      color: FixitColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FixitRadius.lg),
        side: const BorderSide(color: FixitColors.border),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: FixitColors.border,
      thickness: 1,
      space: 1,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: FixitColors.brand,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(0, 50),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FixitRadius.md),
        ),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: FixitColors.brand,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 50),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FixitRadius.md),
        ),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: FixitColors.textPrimary,
        minimumSize: const Size(0, 50),
        side: const BorderSide(color: FixitColors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FixitRadius.md),
        ),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: FixitColors.surface,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: const TextStyle(
          fontSize: 14, color: FixitColors.textMuted, fontWeight: FontWeight.w400),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
        borderSide: const BorderSide(color: FixitColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
        borderSide: const BorderSide(color: FixitColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
        borderSide: const BorderSide(color: FixitColors.brand, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
        borderSide: const BorderSide(color: FixitColors.danger),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: FixitColors.textPrimary,
      contentTextStyle: const TextStyle(color: Colors.white, fontSize: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: FixitColors.brand,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: FixitColors.surface,
      indicatorColor: FixitColors.brandSoft,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
