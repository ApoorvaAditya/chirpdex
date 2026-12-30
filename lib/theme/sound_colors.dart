import 'package:chirpdex/theme/guide_palette.dart';
import 'package:material_ui/material_ui.dart';

/// The colours that carry meaning beyond the `ColorScheme`: the three sound
/// lanes and the bird families. Read it with `context.sounds`.
@immutable
final class SoundColors extends ThemeExtension<SoundColors> {
  /// Creates the colours.
  const new({
    required this.song,
    required this.call,
    required this.other,
    required this.songWash,
    required this.callWash,
    required this.otherWash,
    required this.onWash,
    required this.onFamily,
    required this.brightness,
  });

  /// Light theme.
  static const SoundColors light = SoundColors(
    song: GuidePalette.song,
    call: GuidePalette.call,
    other: GuidePalette.other,
    songWash: GuidePalette.songWash,
    callWash: GuidePalette.callWash,
    otherWash: GuidePalette.otherWash,
    onWash: GuidePalette.ink,
    onFamily: GuidePalette.ink,
    brightness: Brightness.light,
  );

  /// Dark theme: the washes become deep tints of each colour.
  static const SoundColors dark = SoundColors(
    song: GuidePalette.song,
    call: GuidePalette.call,
    other: GuidePalette.other,
    songWash: Color(0xFF3A1D16),
    callWash: Color(0xFF0E2E2A),
    otherWash: Color(0xFF221B44),
    onWash: GuidePalette.nightInk,
    onFamily: GuidePalette.ink,
    brightness: Brightness.dark,
  );

  /// Songs: the lane's mark and play button.
  final Color song;

  /// Calls.
  final Color call;

  /// Other sounds.
  final Color other;

  /// Behind the songs lane.
  final Color songWash;

  /// Behind the calls lane.
  final Color callWash;

  /// Behind the other-sounds lane.
  final Color otherWash;

  /// Text on a wash.
  final Color onWash;

  /// Text on a family colour.
  final Color onFamily;

  /// Which family colours to use.
  final Brightness brightness;

  /// The colour of the family numbered [familyNumber].
  Color family(int familyNumber) =>
      GuidePalette.family(familyNumber, brightness);

  @override
  SoundColors copyWith({
    Color? song,
    Color? call,
    Color? other,
    Color? songWash,
    Color? callWash,
    Color? otherWash,
    Color? onWash,
    Color? onFamily,
    Brightness? brightness,
  }) => SoundColors(
    song: song ?? this.song,
    call: call ?? this.call,
    other: other ?? this.other,
    songWash: songWash ?? this.songWash,
    callWash: callWash ?? this.callWash,
    otherWash: otherWash ?? this.otherWash,
    onWash: onWash ?? this.onWash,
    onFamily: onFamily ?? this.onFamily,
    brightness: brightness ?? this.brightness,
  );

  @override
  SoundColors lerp(covariant SoundColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t) ?? a;
    return SoundColors(
      song: mix(song, other.song),
      call: mix(call, other.call),
      other: mix(this.other, other.other),
      songWash: mix(songWash, other.songWash),
      callWash: mix(callWash, other.callWash),
      otherWash: mix(otherWash, other.otherWash),
      onWash: mix(onWash, other.onWash),
      onFamily: mix(onFamily, other.onFamily),
      brightness: t < 0.5 ? brightness : other.brightness,
    );
  }
}
