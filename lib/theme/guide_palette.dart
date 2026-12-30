import 'package:material_ui/material_ui.dart';

/// Chirpdex's palette: a field guide that learned to sing. White pages,
/// near-black ink, three sound colours and one button colour. Screens read
/// colours from the theme (`ColorScheme` and `SoundColors`), which
/// `AppTheme` builds from these; only the theme reads them directly.
abstract final class GuidePalette {
  /// The page.
  static const Color page = Color(0xFFFFFFFF);

  /// The page by lamplight (dark theme).
  static const Color night = Color(0xFF0F1214);

  /// Ink: text, rules, sonogram ink.
  static const Color ink = Color(0xFF111417);

  /// Ink by lamplight.
  static const Color nightInk = Color(0xFFF4F2EC);

  /// Secondary text.
  static const Color mute = Color(0xFF5D646B);

  /// Secondary text by lamplight.
  static const Color nightMute = Color(0xFFA9B0B6);

  /// Cards and chips.
  static const Color paper = Color(0xFFF4F2EC);

  /// Cards and chips by lamplight.
  static const Color nightPaper = Color(0xFF191E21);

  /// Rules between rows.
  static const Color rule = Color(0xFFE6E3DC);

  /// Rules by lamplight.
  static const Color nightRule = Color(0xFF2A3034);

  /// Songs.
  static const Color song = Color(0xFFFF5A36);

  /// Calls.
  static const Color call = Color(0xFF009E8F);

  /// Other sounds: drumming, wing sounds.
  static const Color other = Color(0xFF6B4CFF);

  /// The one button colour.
  static const Color yolk = Color(0xFFFFCF3F);

  /// Pale washes behind each lane (light theme).
  static const Color songWash = Color(0xFFFFE5DE);

  /// Pale wash behind the calls lane.
  static const Color callWash = Color(0xFFD6F1EE);

  /// Pale wash behind the other-sounds lane.
  static const Color otherWash = Color(0xFFE6E0FF);

  /// The colour of the family numbered [familyNumber]: one of 24 hues around
  /// the wheel, stepping by 7 so neighbouring families differ. By lamplight
  /// the colours are darker so they do not glare; ink stays readable on both.
  static Color family(int familyNumber, Brightness brightness) {
    final hue = ((familyNumber - 1) * 7 % 24) * 15.0;
    return HSLColor.fromAHSL(
      1,
      hue,
      0.72,
      brightness == Brightness.dark ? 0.62 : 0.72,
    ).toColor();
  }
}
