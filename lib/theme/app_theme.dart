import 'package:chirpdex/theme/app_spacing.dart';
import 'package:chirpdex/theme/guide_palette.dart';
import 'package:chirpdex/theme/sound_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Single source of truth for the app's look on every platform.
///
/// - Colours are the field guide palette ([GuidePalette]): white page and
///   near-black ink, the guide by lamplight in dark mode. Coral, teal and
///   violet are kept for sound ([SoundColors]), one colour per bird family,
///   and yolk for prominent buttons. Roles the palette does not name come
///   from `ColorScheme.fromSeed`.
/// - Type: Syne for display and headline styles (big common names), Schibsted
///   Grotesk for everything read (its italic sets scientific names), IBM Plex
///   Mono for `labelMedium` (dex numbers, lengths, licences). The fonts are
///   bundled, so they work offline.
/// - Page transitions, scrollbars and tap-target sizes stay Flutter's
///   platform-aware defaults; `VisualDensity.adaptivePlatformDensity` makes
///   desktop and web denser.
/// - High-contrast variants are provided for the OS accessibility setting.
abstract final class AppTheme {
  /// Seed for the colour roles the palette does not set.
  static const Color seedColor = GuidePalette.call;

  /// Display and headline font.
  static const String displayFont = 'Syne';

  /// Body and label font.
  static const String bodyFont = 'SchibstedGrotesk';

  /// Font for dex numbers, lengths and licences.
  static const String monoFont = 'IBMPlexMono';

  /// The white field guide.
  static ThemeData light() => _build(Brightness.light);

  /// The guide by lamplight.
  static ThemeData dark() => _build(Brightness.dark);

  /// Light theme used when the OS requests high contrast.
  static ThemeData highContrastLight() =>
      _build(Brightness.light, highContrast: true);

  /// Dark theme used when the OS requests high contrast.
  static ThemeData highContrastDark() =>
      _build(Brightness.dark, highContrast: true);

  static ThemeData _build(Brightness brightness, {bool highContrast = false}) {
    final colorScheme = _colors(brightness, highContrast: highContrast);
    final base = ThemeData(
      colorScheme: colorScheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: bodyFont,
      extensions: [
        AppSpacing.regular,
        switch (brightness) {
          Brightness.light => SoundColors.light,
          Brightness.dark => SoundColors.dark,
        },
      ],
    );
    return base.copyWith(
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: _text(base.textTheme),
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontFamily: displayFont,
          fontWeight: FontWeight.w800,
          color: colorScheme.onSurface,
        ),
      ),
    );
  }

  static ColorScheme _colors(
    Brightness brightness, {
    required bool highContrast,
  }) {
    final seeded = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      contrastLevel: highContrast ? 1 : 0,
    );
    return switch (brightness) {
      Brightness.light => seeded.copyWith(
        // Ink is the action colour on the page; yolk fills the prominent
        // button (its container), with ink on it.
        primary: GuidePalette.ink,
        onPrimary: GuidePalette.page,
        primaryContainer: GuidePalette.yolk,
        onPrimaryContainer: GuidePalette.ink,
        // Teal and coral are too light for small text on white, so text in
        // those roles uses deeper shades of the same hues.
        secondary: const Color(0xFF00675D),
        onSecondary: GuidePalette.page,
        tertiary: const Color(0xFFB3361A),
        onTertiary: GuidePalette.page,
        surface: GuidePalette.page,
        onSurface: GuidePalette.ink,
        onSurfaceVariant: highContrast ? GuidePalette.ink : GuidePalette.mute,
        surfaceContainerLowest: GuidePalette.page,
        surfaceContainerLow: const Color(0xFFF9F8F4),
        surfaceContainer: GuidePalette.paper,
        surfaceContainerHigh: const Color(0xFFEDEAE2),
        surfaceContainerHighest: const Color(0xFFE6E3DC),
        outline: GuidePalette.ink,
        outlineVariant: highContrast ? GuidePalette.mute : GuidePalette.rule,
      ),
      Brightness.dark => seeded.copyWith(
        primary: GuidePalette.nightInk,
        onPrimary: GuidePalette.night,
        primaryContainer: GuidePalette.yolk,
        onPrimaryContainer: GuidePalette.ink,
        secondary: const Color(0xFF5FD3C6),
        onSecondary: GuidePalette.night,
        tertiary: const Color(0xFFFF9A80),
        onTertiary: GuidePalette.night,
        surface: GuidePalette.night,
        onSurface: GuidePalette.nightInk,
        onSurfaceVariant: highContrast
            ? GuidePalette.nightInk
            : GuidePalette.nightMute,
        surfaceContainerLowest: const Color(0xFF0A0D0E),
        surfaceContainerLow: const Color(0xFF14181A),
        surfaceContainer: GuidePalette.nightPaper,
        surfaceContainerHigh: const Color(0xFF20262A),
        surfaceContainerHighest: const Color(0xFF272E32),
        outline: GuidePalette.nightInk,
        outlineVariant: highContrast
            ? GuidePalette.nightMute
            : GuidePalette.nightRule,
      ),
    };
  }

  static TextStyle? _display(TextStyle? style, {double? height}) =>
      style?.copyWith(
        fontFamily: displayFont,
        fontWeight: FontWeight.w800,
        height: height,
      );

  static TextTheme _text(TextTheme base) => base.copyWith(
    displayLarge: _display(base.displayLarge, height: 0.95),
    displayMedium: _display(base.displayMedium, height: 1),
    displaySmall: _display(base.displaySmall, height: 1),
    headlineLarge: _display(base.headlineLarge, height: 1.05),
    headlineMedium: _display(base.headlineMedium, height: 1.1),
    headlineSmall: _display(base.headlineSmall, height: 1.1),
    titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w800),
    bodyLarge: base.bodyLarge?.copyWith(height: 1.55),
    bodyMedium: base.bodyMedium?.copyWith(height: 1.5),
    labelMedium: base.labelMedium?.copyWith(
      fontFamily: monoFont,
      fontWeight: FontWeight.w500,
    ),
  );
}
