import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Semantic color tokens from Quickoo Mart — Studio Hardware Design System.
@immutable
class QuickooColors extends ThemeExtension<QuickooColors> {
  const QuickooColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.studioBlue,
    required this.studioBlueDeep,
    required this.studioBlueSoft,
    required this.studioBlueBorder,
    required this.onStudioBlueSoft,
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.background,
    required this.surface,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.navBarBg,
    required this.navBarSelectedBg,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color accent;
  final Color studioBlue;
  final Color studioBlueDeep;
  final Color studioBlueSoft;
  final Color studioBlueBorder;
  final Color onStudioBlueSoft;
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color background;
  final Color surface;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color navBarBg;
  final Color navBarSelectedBg;

  static const light = QuickooColors(
    primary: Color(0xFF003441),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF0F4C5C),
    onPrimaryContainer: Color(0xFF87BBCE),
    secondary: Color(0xFFAB3426),
    onSecondary: Color(0xFFFFFFFF),
    accent: Color(0xFFE35D4B),
    studioBlue: Color(0xFF2151DA),
    studioBlueDeep: Color(0xFF0039B5),
    studioBlueSoft: Color(0xFFEFEFFF),
    studioBlueBorder: Color(0xFFDCE1FF),
    onStudioBlueSoft: Color(0xFF001551),
    success: Color(0xFF146C43),
    onSuccess: Color(0xFFFFFFFF),
    warning: Color(0xFFB45309),
    background: Color(0xFFF9F9FA),
    surface: Color(0xFFF9F9FA),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF3F4F5),
    surfaceContainer: Color(0xFFEDEEEF),
    surfaceContainerHigh: Color(0xFFE7E8E9),
    onSurface: Color(0xFF191C1D),
    onSurfaceVariant: Color(0xFF40484B),
    outline: Color(0xFF70787C),
    outlineVariant: Color(0xFFC0C8CB),
    navBarBg: Color(0xFF1F2326),
    navBarSelectedBg: Color(0xFF003441),
  );

  static const dark = QuickooColors(
    primary: Color(0xFF9ACEE1),
    onPrimary: Color(0xFF003542),
    primaryContainer: Color(0xFF0F4C5C),
    onPrimaryContainer: Color(0xFF87BBCE),
    secondary: Color(0xFFFFB4A8),
    onSecondary: Color(0xFF690100),
    accent: Color(0xFFE35D4B),
    studioBlue: Color(0xFF6B8EFF),
    studioBlueDeep: Color(0xFF93ADFF),
    studioBlueSoft: Color(0xFF1A223B),
    studioBlueBorder: Color(0xFF2C3A63),
    onStudioBlueSoft: Color(0xFFDCE1FF),
    success: Color(0xFF34D399),
    onSuccess: Color(0xFF002114),
    warning: Color(0xFFFBBF24),
    background: Color(0xFF111415),
    surface: Color(0xFF111415),
    surfaceContainerLowest: Color(0xFF191C1D),
    surfaceContainerLow: Color(0xFF1D2021),
    surfaceContainer: Color(0xFF242729),
    surfaceContainerHigh: Color(0xFF2C2F31),
    onSurface: Color(0xFFE1E2E4),
    onSurfaceVariant: Color(0xFFC0C8CB),
    outline: Color(0xFF8A9295),
    outlineVariant: Color(0xFF40484B),
    navBarBg: Color(0xFF1C2022),
    navBarSelectedBg: Color(0xFF0F4C5C),
  );

  @override
  QuickooColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? onSecondary,
    Color? accent,
    Color? studioBlue,
    Color? studioBlueDeep,
    Color? studioBlueSoft,
    Color? studioBlueBorder,
    Color? onStudioBlueSoft,
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? background,
    Color? surface,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? navBarBg,
    Color? navBarSelectedBg,
  }) {
    return QuickooColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      accent: accent ?? this.accent,
      studioBlue: studioBlue ?? this.studioBlue,
      studioBlueDeep: studioBlueDeep ?? this.studioBlueDeep,
      studioBlueSoft: studioBlueSoft ?? this.studioBlueSoft,
      studioBlueBorder: studioBlueBorder ?? this.studioBlueBorder,
      onStudioBlueSoft: onStudioBlueSoft ?? this.onStudioBlueSoft,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      navBarBg: navBarBg ?? this.navBarBg,
      navBarSelectedBg: navBarSelectedBg ?? this.navBarSelectedBg,
    );
  }

  @override
  QuickooColors lerp(ThemeExtension<QuickooColors>? other, double t) {
    if (other is! QuickooColors) return this;
    return QuickooColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer:
          Color.lerp(primaryContainer, other.primaryContainer, t)!,
      onPrimaryContainer:
          Color.lerp(onPrimaryContainer, other.onPrimaryContainer, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      studioBlue: Color.lerp(studioBlue, other.studioBlue, t)!,
      studioBlueDeep: Color.lerp(studioBlueDeep, other.studioBlueDeep, t)!,
      studioBlueSoft: Color.lerp(studioBlueSoft, other.studioBlueSoft, t)!,
      studioBlueBorder:
          Color.lerp(studioBlueBorder, other.studioBlueBorder, t)!,
      onStudioBlueSoft:
          Color.lerp(onStudioBlueSoft, other.onStudioBlueSoft, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceContainerLowest:
          Color.lerp(surfaceContainerLowest, other.surfaceContainerLowest, t)!,
      surfaceContainerLow:
          Color.lerp(surfaceContainerLow, other.surfaceContainerLow, t)!,
      surfaceContainer:
          Color.lerp(surfaceContainer, other.surfaceContainer, t)!,
      surfaceContainerHigh:
          Color.lerp(surfaceContainerHigh, other.surfaceContainerHigh, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant:
          Color.lerp(onSurfaceVariant, other.onSurfaceVariant, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      navBarBg: Color.lerp(navBarBg, other.navBarBg, t)!,
      navBarSelectedBg:
          Color.lerp(navBarSelectedBg, other.navBarSelectedBg, t)!,
    );
  }
}

class QuickooTheme {
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radiusFull = 9999;

  static TextStyle displayFont({
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.w600,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.spaceGrotesk(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle bodyFont({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.instrumentSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle monoFont({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w700,
    Color? color,
    double? letterSpacing = -0.2,
  }) {
    return GoogleFonts.spaceMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static ThemeData buildLight() {
    const c = QuickooColors.light;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: c.background,
      colorScheme: ColorScheme.light(
        primary: c.primary,
        onPrimary: c.onPrimary,
        primaryContainer: c.primaryContainer,
        onPrimaryContainer: c.onPrimaryContainer,
        secondary: c.secondary,
        onSecondary: c.onSecondary,
        surface: c.surface,
        onSurface: c.onSurface,
        onSurfaceVariant: c.onSurfaceVariant,
        outline: c.outline,
        outlineVariant: c.outlineVariant,
        error: const Color(0xFFBA1A1A),
      ),
      textTheme: GoogleFonts.instrumentSansTextTheme().apply(
        bodyColor: c.onSurface,
        displayColor: c.onSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      extensions: const [c],
    );
  }

  static ThemeData buildDark() {
    const c = QuickooColors.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: c.background,
      colorScheme: ColorScheme.dark(
        primary: c.primary,
        onPrimary: c.onPrimary,
        primaryContainer: c.primaryContainer,
        onPrimaryContainer: c.onPrimaryContainer,
        secondary: c.secondary,
        onSecondary: c.onSecondary,
        surface: c.surface,
        onSurface: c.onSurface,
        onSurfaceVariant: c.onSurfaceVariant,
        outline: c.outline,
        outlineVariant: c.outlineVariant,
        error: const Color(0xFFFFB4AB),
      ),
      textTheme: GoogleFonts.instrumentSansTextTheme(ThemeData.dark().textTheme)
          .apply(
        bodyColor: c.onSurface,
        displayColor: c.onSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      extensions: const [c],
    );
  }
}

extension QuickooThemeContext on BuildContext {
  QuickooColors get qColors =>
      Theme.of(this).extension<QuickooColors>() ?? QuickooColors.light;
}
