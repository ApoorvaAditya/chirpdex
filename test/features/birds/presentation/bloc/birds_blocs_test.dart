import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chirpdex/features/birds/application/get_bird_media.dart';
import 'package:chirpdex/features/birds/application/get_catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/fixtures.dart';
import '../../helpers.dart';

class _MockGetCatalog extends Mock implements GetCatalog;

class _MockGetRecordings extends Mock implements GetRecordings;

class _MockGetPhoto extends Mock implements GetPhoto;

class _MockGetSummary extends Mock implements GetSummary;

void main() {
  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(northernCardinal.scientific);
  });

  late _MockGetCatalog getCatalog;

  setUp(() {
    getCatalog = _MockGetCatalog();
    when(() => getCatalog(any())).thenAnswer((_) async => right(sampleCatalog));
  });

  group('CatalogBloc', () {
    CatalogState ready({String typed = '', BrowseMode? mode}) =>
        CatalogState.ready(
          catalog: sampleCatalog,
          query: SearchText.of(typed),
          typed: typed,
          mode: mode ?? BrowseMode.families,
        );

    blocTest<CatalogBloc, CatalogState>(
      'loads the list, then follows the search and the mode',
      build: () => CatalogBloc(getCatalog),
      act: (bloc) => bloc
        ..add(const CatalogEvent.started())
        ..add(const CatalogEvent.queryChanged('Owl'))
        ..add(const CatalogEvent.modeChanged(BrowseMode.alphabetical)),
      expect: () => [
        const CatalogState.loading(),
        ready(),
        ready(typed: 'Owl'),
        ready(typed: 'Owl', mode: BrowseMode.alphabetical),
      ],
    );

    blocTest<CatalogBloc, CatalogState>(
      'a failure can be retried; changes before the list loads are ignored',
      setUp: () =>
          when(() => getCatalog(any()))
              .thenAnswer((_) async => left(const CatalogFailure.unreadable())),
      build: () => CatalogBloc(getCatalog),
      act: (bloc) => bloc
        ..add(const CatalogEvent.queryChanged('Owl'))
        ..add(const CatalogEvent.started()),
      expect: () => [
        const CatalogState.loading(),
        const CatalogState.failed(CatalogFailure.unreadable()),
      ],
    );
  });

  group('BirdBloc', () {
    late _MockGetRecordings getRecordings;
    late _MockGetPhoto getPhoto;
    late _MockGetSummary getSummary;

    setUp(() {
      getRecordings = _MockGetRecordings();
      getPhoto = _MockGetPhoto();
      getSummary = _MockGetSummary();
    });

    BirdBloc build() =>
        BirdBloc(getCatalog, getRecordings, getPhoto, getSummary);

    DexNumber dex(int n) => DexNumber.create(n).getOrElse((f) => fail('$f'));

    blocTest<BirdBloc, BirdState>(
      'shows the bird at once, then each part as it arrives',
      setUp: () {
        when(() => getRecordings(any()))
            .thenAnswer((_) async => right([recordingOf(1)]));
        when(() => getPhoto(any()))
            .thenAnswer((_) async => left(const MediaFailure.network(offline)));
        when(() => getSummary(any()))
            .thenAnswer((_) async => right(Some(sampleSummary)));
      },
      build: build,
      act: (bloc) => bloc.add(BirdEvent.started(northernCardinal.dex)),
      verify: (bloc) {
        expect(
          bloc.state,
          BirdState.ready(
            BirdPage(
              bird: northernCardinal,
              recordings: MediaSection.loaded([recordingOf(1)]),
              photo: const MediaSection.failed(MediaFailure.network(offline)),
              summary: MediaSection.loaded(Some(sampleSummary)),
            ),
          ),
        );
        verify(
          () => getRecordings(
            ScientificName.create('Cardinalis cardinalis')
                .getOrElse((f) => fail('$f')),
          ),
        ).called(1);
      },
      expect: () => [
        const BirdState.loading(),
        BirdState.ready(
          BirdPage(
            bird: northernCardinal,
            recordings: const MediaSection<List<Recording>>.loading(),
            photo: const MediaSection<Option<BirdPhoto>>.loading(),
            summary: const MediaSection<Option<BirdSummary>>.loading(),
          ),
        ),
        isA<BirdReady>(),
        isA<BirdReady>(),
        isA<BirdReady>(),
      ],
    );

    blocTest<BirdBloc, BirdState>(
      'an unknown number is not found',
      build: build,
      act: (bloc) => bloc.add(BirdEvent.started(dex(3))),
      expect: () => [const BirdState.loading(), const BirdState.notFound()],
    );

    blocTest<BirdBloc, BirdState>(
      'an unreadable list fails',
      setUp: () => when(() => getCatalog(any())).thenAnswer(
        (_) async =>
            left<CatalogFailure, Catalog>(const CatalogFailure.invalid()),
      ),
      build: build,
      act: (bloc) => bloc.add(BirdEvent.started(dex(1))),
      expect: () => [
        const BirdState.loading(),
        const BirdState.failed(CatalogFailure.invalid()),
      ],
    );
  });
}
