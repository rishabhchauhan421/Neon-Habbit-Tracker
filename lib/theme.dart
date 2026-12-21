import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Colour tokens from the Neon Habit Tracker design.
class Neon {
  Neon._();

  static const bg = Color(0xFF0A0B0F);
  static const nav = Color(0xFF0E1016);
  static const surface = Color(0xFF14161D);
  static const surface2 = Color(0xFF1C1F29);
  static const line = Color(0xFF232733);
  static const line2 = Color(0xFF3A3F4F);
  static const line3 = Color(0xFF4A5063);
  static const text = Color(0xFFF2F4F8);
  static const muted = Color(0xFF9AA1B2);

  static const lime = Color(0xFFC6FF3D);
  static const cyan = Color(0xFF2DE2FF);
  static const pink = Color(0xFFFF5FD2);
  static const violet = Color(0xFFA78BFF);
  static const orange = Color(0xFFFF9F45);
  static const yellow = Color(0xFFFFE94A);

  /// Habit glow colours, in the order shown in the "Make it yours" step.
  static const palette = <Color>[lime, cyan, pink, violet, orange, yellow];
  static const paletteNames = <String>[
    'Lime',
    'Cyan',
    'Pink',
    'Violet',
    'Orange',
    'Yellow',
  ];

  /// The app-wide accent can be one of the first four glows (Settings).
  static const accentCount = 4;
}

/// A soft neon glow, used as a box shadow.
List<BoxShadow> neonGlow(Color c, {double blur = 18, double alpha = 0.5}) => [
  BoxShadow(
    color: c.withValues(alpha: alpha),
    blurRadius: blur,
  ),
];

/// Font helpers. Space Grotesk for display text, Inter for body text.
/// Tests switch Google Fonts off so they never touch the network.
class AppFonts {
  AppFonts._();

  static bool useGoogleFonts = true;

  /// Set from the app's language. Arabic letters join up and Indic letters
  /// stack, so extra letter spacing and tight lines would break them.
  static bool complexScript = false;

  static const _complexLanguages = {'ar', 'bn', 'hi', 'mr', 'ta', 'te', 'ur'};

  static void useLanguage(String code) =>
      complexScript = _complexLanguages.contains(code);

  static double? _height(double? h) =>
      complexScript && h != null && h < 1.4 ? null : h;

  static double? _spacing(double? s) => complexScript ? null : s;

  static TextStyle display({
    double size = 16,
    FontWeight weight = FontWeight.w700,
    Color? color,
    double? height,
    double? letterSpacing,
    List<Shadow>? shadows,
  }) {
    final base = TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color ?? Neon.text,
      height: _height(height),
      letterSpacing: _spacing(letterSpacing),
      shadows: shadows,
    );
    return useGoogleFonts ? GoogleFonts.spaceGrotesk(textStyle: base) : base;
  }

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    final base = TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color ?? Neon.text,
      height: _height(height),
      letterSpacing: _spacing(letterSpacing),
    );
    return useGoogleFonts ? GoogleFonts.inter(textStyle: base) : base;
  }

  /// Small upper-case section label ("QUICK ADD", "UNIT", ...).
  static TextStyle label({Color? color}) => body(
    size: 12,
    weight: FontWeight.w600,
    letterSpacing: 1.7,
    color: color ?? Neon.muted,
  );

  static TextTheme textTheme(TextTheme base) =>
      useGoogleFonts ? GoogleFonts.interTextTheme(base) : base;
}

ThemeData buildTheme(Color accent) {
  final base = ThemeData(brightness: Brightness.dark, useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: Neon.bg,
    canvasColor: Neon.bg,
    colorScheme: ColorScheme.dark(
      primary: accent,
      onPrimary: Neon.bg,
      secondary: accent,
      onSecondary: Neon.bg,
      surface: Neon.surface,
      onSurface: Neon.text,
      error: const Color(0xFFFF6B6B),
    ),
    textTheme: AppFonts.textTheme(base.textTheme)
        .apply(bodyColor: Neon.text, displayColor: Neon.text),
    dialogTheme: const DialogThemeData(
      backgroundColor: Neon.surface,
      surfaceTintColor: Colors.transparent,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Neon.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Neon.surface2,
      contentTextStyle: const TextStyle(color: Neon.text),
      actionTextColor: accent,
      behavior: SnackBarBehavior.floating,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: accent,
      selectionColor: accent.withValues(alpha: 0.3),
      selectionHandleColor: accent,
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: Neon.surface,
      dialBackgroundColor: Neon.surface2,
      hourMinuteColor: Neon.surface2,
      dayPeriodColor: accent.withValues(alpha: 0.2),
    ),
  );
}
