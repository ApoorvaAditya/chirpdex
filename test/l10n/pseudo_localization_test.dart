import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chirpdex/app/not_found_page.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/pages/bird_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/browse_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/family_view.dart';
import 'package:chirpdex/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:chirpdex/features/settings/domain/entities/app_settings.dart';
import 'package:chirpdex/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:chirpdex/features/settings/presentation/pages/settings_page.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// The generator lives in tool/, outside this package's lib.
import '../../tool/pseudo_localizations.dart';
import '../features/birds/helpers.dart';
import '../helpers/fixtures.dart';
import '../helpers/pseudo.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

String _squash(String source) => source.replaceAll(RegExp(r'\s+'), '');

/// Pumps [screen] at phone size, with pseudo-localized strings, [scale] times
/// the text size and the given [direction].
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view
    ..devicePixelRatio = 3
    ..physicalSize = const Size(390 * 3, 720 * 3);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: pseudoLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: direction, child: child!),
      ),
      home: screen,
    ),
  );
  await tester.pump();
}

/// Every text on screen that is not pseudo-localized, except texts written in
/// their own language on purpose (language names carry a `locale`).
List<String> _unlocalized(WidgetTester tester) => [
  for (final text in tester.widgetList<Text>(find.byType(Text)))
    if (text.locale == null && !isPseudoLocalized(text.data ?? ''))
      text.data ?? '',
];

void main() {
  group('pseudoLocalize', () {
    test('accents, lengthens and brackets', () {
      expect(pseudoLocalize('Retry'), '[Ŕéţŕý ƒîļļ]');
      expect(pseudoLocalize('A b, 1!').startsWith('[À ƀ, 1!'), isTrue);
      expect(
        pseudoLocalize('Hello world').length,
        greaterThanOrEqualTo('Hello world'.length * 1.4),
      );
    });

    test('keeps the empty string empty, and knows what is localized', () {
      expect(pseudoLocalize(''), '');
      expect(isPseudoLocalized(pseudoLocalize('Hi')), isTrue);
      expect(isPseudoLocalized('42'), isTrue);
      expect(isPseudoLocalized('Hi'), isFalse);
    });
  });

  test('the committed pseudo localizations are up to date', () {
    final source = File('lib/l10n/gen/app_localizations.dart')
        .readAsStringSync();
    final committed = File('test/helpers/pseudo_localizations.dart')
        .readAsStringSync();
    expect(
      _squash(committed),
      _squash(generatePseudoLocalizations(source)),
      reason: 'Run: fvm dart run tool/pseudo_localizations.dart',
    );
  });

  group('screens at twice the text size, with longer strings', () {
    for (final direction in TextDirection.values) {
      group(direction.name, () {
        testWidgets('NotFoundPage', (tester) async {
          await _pump(
            tester,
            const NotFoundPage(),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        for (final entry in {
          'families': BrowseMode.families,
          'A to Z': BrowseMode.alphabetical,
        }.entries) {
          testWidgets('BrowseView (${entry.key})', (tester) async {
            final bloc = MockCatalogBloc();
            whenListen(
              bloc,
              const Stream<CatalogState>.empty(),
              initialState: CatalogState.ready(
                catalog: sampleCatalog,
                query: SearchText.of(''),
                typed: '',
                mode: entry.value,
              ),
            );
            await _pump(
              tester,
              BlocProvider<CatalogBloc>.value(
                value: bloc,
                child: const BrowseView(),
              ),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), everyElement(isIn(_dataTexts)));
          });
        }

        testWidgets('FamilyView', (tester) async {
          final bloc = MockCatalogBloc();
          whenListen(
            bloc,
            const Stream<CatalogState>.empty(),
            initialState: CatalogState.ready(
              catalog: sampleCatalog,
              query: SearchText.of(''),
              typed: '',
              mode: BrowseMode.families,
            ),
          );
          await _pump(
            tester,
            BlocProvider<CatalogBloc>.value(
              value: bloc,
              child: FamilyView(number: owls.number),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), everyElement(isIn(_dataTexts)));
        });

        for (final entry in {
          'full': fullPage(),
          'no key': fullPage(
            recordings: const MediaSection.failed(MediaFailure.needsKey()),
          ),
        }.entries) {
          testWidgets('BirdView (${entry.key})', (tester) async {
            final bloc = MockBirdBloc();
            whenListen(
              bloc,
              const Stream<BirdState>.empty(),
              initialState: BirdState.ready(entry.value),
            );
            await _pump(
              tester,
              withPictures(
                BlocProvider<BirdBloc>.value(
                  value: bloc,
                  child: const BirdView(),
                ),
              ),
              scale: 2,
              direction: direction,
            );
            await tester.pump(const Duration(milliseconds: 100));
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(
              _unlocalized(tester),
              // Names, places and credits come from the data, not the app.
              everyElement(isIn(_dataTexts)),
            );
          });
        }

        testWidgets('SettingsPage', (tester) async {
          final settings = _MockSettingsBloc();
          whenListen(
            settings,
            const Stream<SettingsState>.empty(),
            initialState: const SettingsState.ready(AppSettings.defaults),
          );
          final offline = _MockOfflineBloc();
          whenListen(
            offline,
            const Stream<OfflineDataState>.empty(),
            initialState: const OfflineDataState.idle(),
          );
          await _pump(
            tester,
            MultiBlocProvider(
              providers: [
                BlocProvider<SettingsBloc>.value(value: settings),
                BlocProvider<OfflineDataBloc>.value(value: offline),
              ],
              child: const SettingsPage(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });
      });
    }
  });
}

/// Texts shown on screens as the data has them: names of birds and
/// families, and what sources wrote.
final Set<String> _dataTexts = {
  for (final bird in sampleCatalog.species.items) ...[
    bird.english.value,
    bird.scientific.value,
  ],
  for (final family in sampleCatalog.families.items) ...[
    family.english.value,
    family.scientific.value,
  ],
  'song · Indiana, United States',
  'call · Indiana, United States',
  'other · Indiana, United States',
  sampleSummary.text.value,
};
