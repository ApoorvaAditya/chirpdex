import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chirpdex/di/injection.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/pages/bird_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/browse_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/family_view.dart';
import 'package:chirpdex/features/birds/presentation/routes/birds_routes.dart';
import 'package:chirpdex/features/birds/presentation/widgets/sound_lanes.dart';
import 'package:chirpdex/features/settings/presentation/routes/settings_route.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/fixtures.dart';
import '../../helpers.dart';

CatalogState _ready({String typed = '', BrowseMode? mode}) =>
    CatalogState.ready(
      catalog: sampleCatalog,
      query: SearchText.of(typed),
      typed: typed,
      mode: mode ?? BrowseMode.families,
    );

void main() {
  late MockCatalogBloc catalogBloc;
  late MockBirdBloc birdBloc;

  setUpAll(() {
    registerFallbackValue(const CatalogEvent.started());
    registerFallbackValue(BirdEvent.started(northernCardinal.dex));
  });

  setUp(() {
    catalogBloc = MockCatalogBloc();
    birdBloc = MockBirdBloc();
    getIt
      ..registerFactory<CatalogBloc>(() => catalogBloc)
      ..registerFactory<BirdBloc>(() => birdBloc);
    // Family and bird pages sit on top of the browse screen.
    whenListen(
      catalogBloc,
      const Stream<CatalogState>.empty(),
      initialState: _ready(),
    );
  });

  tearDown(getIt.reset);

  void catalogIs(CatalogState state) => whenListen(
    catalogBloc,
    const Stream<CatalogState>.empty(),
    initialState: state,
  );

  void birdIs(BirdState state) => whenListen(
    birdBloc,
    const Stream<BirdState>.empty(),
    initialState: state,
  );

  /// The app's bird routes (and a stand-in settings page) at [location].
  Future<void> pumpAt(
    WidgetTester tester,
    String location, {
    ThemeData? theme,
    bool tall = false,
  }) async {
    if (tall) {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(420, 2400);
      addTearDown(tester.view.reset);
    }
    final router = GoRouter(
      initialLocation: location,
      routes: [
        $browseRoute,
        GoRoute(
          path: const SettingsRoute().location,
          builder: (_, _) => const Scaffold(body: Text('settings')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      withPictures(
        MaterialApp.router(
          theme: theme ?? AppTheme.light(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  group('BrowseView', () {
    testWidgets('loads the list when it opens', (tester) async {
      catalogIs(const CatalogState.loading());
      await pumpAt(tester, '/');
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      verify(() => catalogBloc.add(const CatalogEvent.started())).called(1);
    });

    testWidgets('an unreadable list offers a retry', (tester) async {
      catalogIs(const CatalogState.failed(CatalogFailure.unreadable()));
      await pumpAt(tester, '/');
      expect(find.text('The bird list could not be read.'), findsOneWidget);
      clearInteractions(catalogBloc);
      await tester.tap(find.text('Try again'));
      verify(() => catalogBloc.add(const CatalogEvent.started())).called(1);
    });

    testWidgets('lists families; a family opens its birds', (tester) async {
      catalogIs(_ready());
      await pumpAt(tester, '/');
      expect(find.text('Owls'), findsOneWidget);
      expect(find.text('2 species'), findsOneWidget);
      expect(find.text('1 species'), findsOneWidget);

      await tester.tap(find.text('A to Z'));
      verify(
        () => catalogBloc.add(
          const CatalogEvent.modeChanged(BrowseMode.alphabetical),
        ),
      ).called(1);

      await tester.tap(find.text('Owls'));
      await settle(tester);
      expect(find.byType(FamilyView), findsOneWidget);
    });

    testWidgets('A to Z shows every bird; a tile opens its page', (
      tester,
    ) async {
      catalogIs(_ready(mode: BrowseMode.alphabetical));
      birdIs(const BirdState.loading());
      await pumpAt(tester, '/');
      expect(find.text('No. 00004'), findsOneWidget);
      await tester.tap(find.text('Northern Cardinal'));
      await settle(tester);
      expect(find.byType(BirdView), findsOneWidget);
      verify(() => birdBloc.add(BirdEvent.started(northernCardinal.dex)))
          .called(1);
    });

    testWidgets('typing searches; results are counted', (tester) async {
      catalogIs(_ready(typed: 'owl'));
      await pumpAt(tester, '/');
      expect(find.text('2 birds'), findsOneWidget);
      expect(find.byType(SegmentedButton<BrowseMode>), findsNothing);
      await tester.enterText(find.byType(TextField), 'tawny');
      verify(() => catalogBloc.add(const CatalogEvent.queryChanged('tawny')))
          .called(1);
    });

    testWidgets('a search that finds nothing says so', (tester) async {
      catalogIs(_ready(typed: ' penguin '));
      await pumpAt(tester, '/');
      expect(find.text('No birds match “penguin”.'), findsOneWidget);
    });

    testWidgets('the settings button opens settings', (tester) async {
      catalogIs(_ready());
      await pumpAt(tester, '/');
      await tester.tap(find.byTooltip('Open settings'));
      await settle(tester);
      expect(find.text('settings'), findsOneWidget);
    });

    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('meets accessibility guidelines ($name)', (tester) async {
        final semantics = tester.ensureSemantics();
        catalogIs(_ready(mode: BrowseMode.alphabetical));
        await pumpAt(tester, '/', theme: theme);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        catalogIs(_ready());
        await pumpAt(tester, '/', theme: theme);
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });

  group('FamilyView', () {
    testWidgets('shows the family and its birds', (tester) async {
      catalogIs(_ready());
      await pumpAt(tester, '/families/1');
      expect(find.text('Strigidae'), findsOneWidget);
      expect(find.text('Great Horned Owl'), findsOneWidget);
      expect(find.text('Northern Cardinal'), findsNothing);
    });

    testWidgets('loading, a failure with a retry, and an unknown family', (
      tester,
    ) async {
      catalogIs(const CatalogState.loading());
      await pumpAt(tester, '/families/1');
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      catalogIs(const CatalogState.failed(CatalogFailure.invalid()));
      await pumpAt(tester, '/families/1');
      clearInteractions(catalogBloc);
      await tester.tap(find.text('Try again'));
      verify(() => catalogBloc.add(const CatalogEvent.started())).called(1);

      catalogIs(_ready());
      await pumpAt(tester, '/families/3');
      expect(find.text('There is no family with this number.'), findsOneWidget);
      await tester.tap(find.text('Go to home'));
      await settle(tester);
      expect(find.byType(BrowseView), findsOneWidget);
    });

    testWidgets('meets accessibility guidelines', (tester) async {
      final semantics = tester.ensureSemantics();
      catalogIs(_ready());
      for (final theme in [AppTheme.light(), AppTheme.dark()]) {
        await pumpAt(tester, '/families/2', theme: theme);
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      }
      semantics.dispose();
    });
  });

  group('BirdView', () {
    testWidgets('a full page: header, photo, lanes and description', (
      tester,
    ) async {
      birdIs(BirdState.ready(fullPage()));
      await pumpAt(tester, '/birds/4', tall: true);
      expect(find.text('Northern Cardinal'), findsOneWidget);
      expect(find.text('No. 00004 · Cardinalidae'), findsOneWidget);
      expect(
        find.text(
          'Photo (c) Pat Photographer, some rights reserved (CC BY-NC)',
        ),
        findsOneWidget,
      );
      expect(find.text('Songs'), findsOneWidget);
      expect(find.text('Calls'), findsOneWidget);
      expect(find.text('Other sounds'), findsOneWidget);
      expect(
        find.text('Sam Recordist · CC BY-NC-SA 4.0 · XC1'),
        findsOneWidget,
      );
      expect(find.text('1:24'), findsNWidgets(3));
      expect(find.text('Quality A'), findsOneWidget);
      expect(find.text('Quality B'), findsOneWidget);
      expect(find.text('Not rated'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('From Wikipedia · CC BY-SA'),
        200,
      );
      expect(find.text(sampleSummary.text.value), findsOneWidget);
    });

    testWidgets('parts still loading', (tester) async {
      birdIs(
        BirdState.ready(
          fullPage(
            recordings: const MediaSection.loading(),
            photo: const MediaSection.loading(),
            summary: const MediaSection.loading(),
          ),
        ),
      );
      await pumpAt(tester, '/birds/4');
      expect(find.bySemanticsLabel('Loading recordings'), findsOneWidget);
      expect(find.bySemanticsLabel('Loading the description'), findsOneWidget);
    });

    testWidgets('no recordings, no key, no article, failures', (tester) async {
      birdIs(
        BirdState.ready(
          fullPage(
            recordings: const MediaSection.loaded(<Recording>[]),
            photo: const MediaSection.loaded(None()),
            summary: const MediaSection.loaded(None()),
          ),
        ),
      );
      await pumpAt(tester, '/birds/4', tall: true);
      expect(
        find.text('xeno-canto has no recordings of this bird yet.'),
        findsOneWidget,
      );
      expect(
        find.text('Wikipedia has no article on this bird.'),
        findsOneWidget,
      );

      birdIs(
        BirdState.ready(
          fullPage(
            recordings: const MediaSection.failed(MediaFailure.needsKey()),
            summary: const MediaSection.failed(MediaFailure.network(offline)),
          ),
        ),
      );
      await pumpAt(tester, '/birds/4', tall: true);
      expect(
        find.textContaining('Recordings need a xeno-canto API key'),
        findsOneWidget,
      );
      expect(find.textContaining('connection'), findsOneWidget);
    });

    testWidgets('loading, an unknown bird and an unreadable list', (
      tester,
    ) async {
      birdIs(const BirdState.loading());
      await pumpAt(tester, '/birds/4');
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      birdIs(const BirdState.notFound());
      await pumpAt(tester, '/birds/3');
      expect(find.text('There is no bird with this number.'), findsOneWidget);

      birdIs(const BirdState.failed(CatalogFailure.unreadable()));
      await pumpAt(tester, '/birds/3');
      expect(find.text('The bird list could not be read.'), findsOneWidget);
    });

    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('meets accessibility guidelines ($name)', (tester) async {
        final semantics = tester.ensureSemantics();
        birdIs(BirdState.ready(fullPage()));
        await pumpAt(tester, '/birds/4', theme: theme, tall: true);
        await tester.pump(const Duration(milliseconds: 100));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });

  testWidgets('a lane shows its best five recordings', (tester) async {
    await tester.pumpWidget(
      withPictures(
        MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: SoundLanes(
                recordings: [
                  for (var i = 1; i <= 7; i++)
                    recordingOf(
                      i,
                      quality: RecordingQuality.c,
                      kinds: const None(),
                      place: const None(),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('7 recordings'), findsOneWidget);
    expect(find.byType(RecordingRow), findsNWidgets(SoundLanes.shown));
    expect(find.text('Other sounds'), findsNothing);
    expect(find.text('0 recordings'), findsOneWidget, reason: 'no calls');
    expect(
      find.text('song · Indiana, United States'),
      findsNothing,
      reason: 'no kinds or place given',
    );
    expect(SoundLane.values, hasLength(3));
    expect(BirdPhoto, isNotNull);
  });
}
