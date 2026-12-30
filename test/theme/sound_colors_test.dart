import 'package:chirpdex/theme/app_theme.dart';
import 'package:chirpdex/theme/guide_palette.dart';
import 'package:chirpdex/theme/sound_colors.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const light = SoundColors.light;
  const dark = SoundColors.dark;

  test('copyWith replaces only the given values', () {
    final copy = light.copyWith(song: dark.songWash);
    expect(copy.song, dark.songWash);
    expect(copy.call, light.call);
    final all = light.copyWith(
      song: dark.song,
      call: dark.call,
      other: dark.other,
      songWash: dark.songWash,
      callWash: dark.callWash,
      otherWash: dark.otherWash,
      onWash: dark.onWash,
      onFamily: dark.onFamily,
      brightness: Brightness.dark,
    );
    expect(all.onWash, dark.onWash);
    expect(all.brightness, Brightness.dark);
    expect(light.copyWith().songWash, light.songWash);
  });

  test('lerp blends colours and switches families halfway', () {
    expect(light.lerp(null, 0.5), same(light));
    expect(light.lerp(dark, 0.2).brightness, Brightness.light);
    final late = light.lerp(dark, 0.8);
    expect(late.brightness, Brightness.dark);
    expect(late.songWash, isNot(light.songWash));
    expect(light.lerp(dark, 1).otherWash, dark.otherWash);
  });

  test('neighbouring families get different colours; 24 hues in all', () {
    final colours = {for (var n = 1; n <= 24; n++) light.family(n)};
    expect(colours, hasLength(24));
    expect(light.family(1), light.family(25));
    expect(dark.family(5), isNot(light.family(5)));
    expect(GuidePalette.family(2, Brightness.light), light.family(2));
  });

  testWidgets('every theme carries its sound colours', (tester) async {
    for (final (theme, expected) in [
      (AppTheme.light(), light),
      (AppTheme.highContrastLight(), light),
      (AppTheme.dark(), dark),
      (AppTheme.highContrastDark(), dark),
    ]) {
      late SoundColors found;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          darkTheme: theme,
          themeMode: ThemeMode.dark,
          home: Builder(
            builder: (context) {
              found = context.sounds;
              return const SizedBox();
            },
          ),
        ),
      );
      // The app animates from the previous theme to this one.
      await tester.pumpAndSettle();
      expect(found.brightness, expected.brightness);
    }
  });

  testWidgets('a theme without them falls back to the light ones', (
    tester,
  ) async {
    late SoundColors found;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(),
        home: Builder(
          builder: (context) {
            found = context.sounds;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(found, same(SoundColors.light));
  });
}
