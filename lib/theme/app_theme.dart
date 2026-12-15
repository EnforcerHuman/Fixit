/// Fixit design language v2.
///
/// Every colour, type size, spacing step, radius, shadow and duration the app
/// uses is declared here and nowhere else. A screen should never write a raw
/// hex value or a magic number: it reads a token from this file, so changing
/// the brand is one edit here rather than a search across 200 screens.
///
/// The values come from the approved style tile (Fixit - Design Language v2).
/// The brand blue is the one the app already used (#045EA7), kept so the
/// existing identity carries over.
library;

import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Colour
// ---------------------------------------------------------------------------

class FixitColors {
  FixitColors._();

  // Brand ramp: deep end is the header gradient start, soft end is the wash
  // behind icons and selected states.
  static const Color brandDeep = Color(0xFF03213B);
  static const Color brandInk = Color(0xFF062C4A);
  static const Color brand = Color(0xFF045EA7);
  static const Color brand600 = Color(0xFF0A6FC4);
  static const Color brand400 = Color(0xFF3B8DEA);
  static const Color brand200 = Color(0xFFA9CFFD);
  static const Color brandSoft = Color(0xFFE8F1F9);

  /// Legacy alias kept so older screens compile unchanged.
  static const Color brandDark = brandInk;

  // Secondary accents. Accent is a teal used for one call to action per screen
  // at most; cyan and amber are supporting only.
  static const Color accent = Color(0xFF11B5A4);
  static const Color cyan = Color(0xFF29A3C9);
  static const Color amber = Color(0xFFF5A524);
  static const Color amberSoft = Color(0xFFFDF3E2);

  // Neutrals. Canvas is near-white so body text keeps its contrast.
  static const Color canvas = Color(0xFFF4F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE4E9F2);
  static const Color textPrimary = Color(0xFF0B1220); // ink
  static const Color textSecondary = Color(0xFF5A6472); // ink-2
  static const Color textMuted = Color(0xFF98A2B3); // ink-3

  // Status.
  static const Color success = Color(0xFF0F9D58);
  static const Color successSoft = Color(0xFFE6F4EC);
  static const Color warning = Color(0xFFB54708);
  static const Color warningSoft = Color(0xFFFEF3E7);
  static const Color danger = Color(0xFFD92D20);
  static const Color dangerSoft = Color(0xFFFDECEA);

  // Glass: only for chrome that sits on the brand gradient (nav, floating
  // actions, search) and for the caption card over a photo. Never behind body
  // text.
  static const Color glassFill = Color(0x2EFFFFFF);
  static const Color glassFillStrong = Color(0xE6FFFFFF);
  static const Color glassBorder = Color(0x4DFFFFFF);
  static const Color scrim = Color(0x6603213B);

  // Text on the brand gradient.
  static const Color onBrand = Color(0xFFFFFFFF);
  static const Color onBrandMuted = Color(0xCCFFFFFF);

  // Gradients.
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandInk, brand, brand600],
    stops: [0.0, 0.62, 1.0],
  );

  static const LinearGradient deepGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [brandDeep, brandInk, brand],
    stops: [0.0, 0.32, 1.0],
  );

  /// Soft wash used behind empty states and the trust strip.
  static const LinearGradient auroraGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandSoft, Color(0xFFEFF7F5)],
  );

  /// Teal accent gradient for one call to action per screen.
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color(0xFF0F9E90)],
  );

  /// Fallback tile gradient used wherever a photo is unavailable.
  static const LinearGradient tileGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brand400, brand],
  );

  static const LinearGradient tileGradientAlt = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [cyan, brand600],
  );

  static const LinearGradient tileGradientAccent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, cyan],
  );
}

// ---------------------------------------------------------------------------
// Type
// ---------------------------------------------------------------------------

/// The type scale. One display size per screen; body is 15 at 1.45 line
/// height; the smallest size is 11 and only for overlines.
class FixitType {
  FixitType._();

  static const String family = 'Inter';

  static const TextStyle display = TextStyle(
    fontFamily: family,
    fontSize: 30,
    height: 1.12,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.7,
    color: FixitColors.textPrimary,
  );

  static const TextStyle displayOnDark = TextStyle(
    fontFamily: family,
    fontSize: 28,
    height: 1.16,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
    color: FixitColors.onBrand,
  );

  static const TextStyle titleXl = TextStyle(
    fontFamily: family,
    fontSize: 24,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: FixitColors.textPrimary,
  );

  static const TextStyle titleL = TextStyle(
    fontFamily: family,
    fontSize: 20,
    height: 1.25,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: FixitColors.textPrimary,
  );

  static const TextStyle titleM = TextStyle(
    fontFamily: family,
    fontSize: 16,
    height: 1.3,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
    color: FixitColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 1.45,
    fontWeight: FontWeight.w400,
    color: FixitColors.textPrimary,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 1.45,
    fontWeight: FontWeight.w600,
    color: FixitColors.textPrimary,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: family,
    fontSize: 15,
    height: 1.45,
    fontWeight: FontWeight.w400,
    color: FixitColors.textSecondary,
  );

  static const TextStyle small = TextStyle(
    fontFamily: family,
    fontSize: 13,
    height: 1.4,
    fontWeight: FontWeight.w400,
    color: FixitColors.textSecondary,
  );

  static const TextStyle label = TextStyle(
    fontFamily: family,
    fontSize: 12,
    height: 1.3,
    fontWeight: FontWeight.w600,
    color: FixitColors.textSecondary,
  );

  static const TextStyle overline = TextStyle(
    fontFamily: family,
    fontSize: 11,
    height: 1.3,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
    color: FixitColors.textMuted,
  );

  /// Overline used on the brand gradient.
  static const TextStyle overlineOnDark = TextStyle(
    fontFamily: family,
    fontSize: 11,
    height: 1.3,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
    color: FixitColors.onBrandMuted,
  );
}

// ---------------------------------------------------------------------------
// Spacing
// ---------------------------------------------------------------------------

/// A 4pt scale. The named steps (xs..xl) are the ones screens should use; the
/// numbered ones exist for the odd 12 or 20.
class FixitSpace {
  FixitSpace._();

  static const double space1 = 4;
  static const double space2 = 8;
  static const double space3 = 12;
  static const double space4 = 16;
  static const double space5 = 20;
  static const double space6 = 24;
  static const double space8 = 32;
  static const double space10 = 40;

  static const double xs = space1;
  static const double sm = space2;
  static const double md = space4;
  static const double lg = space6;
  static const double xl = space8;

  /// Horizontal page gutter used by every screen.
  static const double gutter = space4;
}

// ---------------------------------------------------------------------------
// Radii
// ---------------------------------------------------------------------------

class FixitRadius {
  FixitRadius._();

  static const double sm = 8; // small: chips' inner blocks, thumbnails
  static const double md = 12; // controls: inputs, buttons
  static const double lg = 16; // cards, icon tiles
  static const double xl = 20; // sheets, hero photo cards
  static const double nav = 28; // floating navigation bar
  static const double pill = 999; // chips, avatars, search field

  static BorderRadius get control => BorderRadius.circular(md);
  static BorderRadius get card => BorderRadius.circular(lg);
  static BorderRadius get sheet => BorderRadius.circular(xl);
}

// ---------------------------------------------------------------------------
// Elevation
// ---------------------------------------------------------------------------

/// Three levels and a dark chrome shadow. Cards are white with a 1px border
/// and the softest shadow; floating chrome takes the lifted one.
class FixitElevation {
  FixitElevation._();

  static const List<BoxShadow> cards = [
    BoxShadow(
      color: Color(0x0F0B1220),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> floating = [
    BoxShadow(
      color: Color(0x1A0B1220),
      blurRadius: 18,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> sheets = [
    BoxShadow(
      color: Color(0x260B1220),
      blurRadius: 32,
      offset: Offset(0, 16),
    ),
  ];

  /// Shadow for chrome that sits on the brand gradient.
  static const List<BoxShadow> chrome = [
    BoxShadow(
      color: Color(0x3303213B),
      blurRadius: 24,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> none = <BoxShadow>[];
}

// ---------------------------------------------------------------------------
// Motion
// ---------------------------------------------------------------------------

/// One motion vocabulary: 140ms for state changes you touch, 220ms for
/// something appearing, 320ms for a whole screen or sheet. Nothing animates in
/// a loop.
class FixitMotion {
  FixitMotion._();

  static const Duration fast = Duration(milliseconds: 140);
  static const Duration base = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 320);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeInOutCubic;

  /// Scale applied while a tappable surface is held.
  static const double pressScale = 0.97;
}

// ---------------------------------------------------------------------------
// Theme
// ---------------------------------------------------------------------------

ThemeData buildFixitTheme() {
  final ColorScheme scheme = ColorScheme.fromSeed(
    seedColor: FixitColors.brand,
    brightness: Brightness.light,
  ).copyWith(
    primary: FixitColors.brand,
    onPrimary: Colors.white,
    secondary: FixitColors.accent,
    onSecondary: Colors.white,
    surface: FixitColors.surface,
    onSurface: FixitColors.textPrimary,
    error: FixitColors.danger,
    onError: Colors.white,
    outline: FixitColors.border,
    outlineVariant: FixitColors.border,
    surfaceTint: Colors.transparent,
  );

  final TextTheme text = TextTheme(
    displayLarge: FixitType.display,
    displayMedium: FixitType.display,
    displaySmall: FixitType.display,
    headlineLarge: FixitType.titleXl,
    headlineMedium: FixitType.titleXl,
    headlineSmall: FixitType.titleL,
    titleLarge: FixitType.titleL,
    titleMedium: FixitType.titleM,
    titleSmall: FixitType.bodyStrong,
    bodyLarge: FixitType.body,
    bodyMedium: FixitType.bodySecondary,
    bodySmall: FixitType.small,
    labelLarge: FixitType.bodyStrong,
    labelMedium: FixitType.label,
    labelSmall: FixitType.overline,
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: FixitType.family,
    colorScheme: scheme,
    scaffoldBackgroundColor: FixitColors.canvas,
    textTheme: text,
    primaryTextTheme: text.apply(
      bodyColor: FixitColors.onBrand,
      displayColor: FixitColors.onBrand,
    ),
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: const AppBarTheme(
      backgroundColor: FixitColors.canvas,
      foregroundColor: FixitColors.textPrimary,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: FixitType.family,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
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
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FixitRadius.md),
        ),
        textStyle: const TextStyle(
          fontFamily: FixitType.family,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: FixitColors.brand,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FixitRadius.md),
        ),
        textStyle: const TextStyle(
          fontFamily: FixitType.family,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: FixitColors.textPrimary,
        backgroundColor: FixitColors.surface,
        minimumSize: const Size(0, 56),
        side: const BorderSide(color: FixitColors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FixitRadius.md),
        ),
        textStyle: const TextStyle(
          fontFamily: FixitType.family,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: FixitColors.brand,
        textStyle: const TextStyle(
          fontFamily: FixitType.family,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: FixitColors.surface,
      isDense: false,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      hintStyle: const TextStyle(
        fontFamily: FixitType.family,
        fontSize: 15,
        color: FixitColors.textMuted,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: FixitType.bodySecondary,
      errorStyle: const TextStyle(
        fontFamily: FixitType.family,
        fontSize: 12.5,
        color: FixitColors.danger,
      ),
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
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
        borderSide: const BorderSide(color: FixitColors.danger, width: 1.6),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: FixitColors.brandDeep,
      contentTextStyle: const TextStyle(
        fontFamily: FixitType.family,
        color: Colors.white,
        fontSize: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FixitRadius.md),
      ),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: FixitColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FixitRadius.xl),
      ),
      titleTextStyle: FixitType.titleM,
      contentTextStyle: FixitType.bodySecondary,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: FixitColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(FixitRadius.xl),
        ),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: FixitColors.brand,
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      side: const BorderSide(color: FixitColors.border, width: 1.6),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return FixitColors.brand;
        return Colors.transparent;
      }),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: FixitColors.surface,
      indicatorColor: FixitColors.brandSoft,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(
          fontFamily: FixitType.family,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
