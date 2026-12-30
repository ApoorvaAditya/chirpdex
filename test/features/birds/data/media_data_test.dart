import 'dart:convert';
import 'dart:typed_data';

import 'package:chirpdex/config/app_config.dart';
import 'package:chirpdex/features/birds/application/get_bird_media.dart';
import 'package:chirpdex/features/birds/data/birds_data_module.dart';
import 'package:chirpdex/features/birds/data/datasources/media_apis.dart';
import 'package:chirpdex/features/birds/data/models/media_dtos.dart';
import 'package:chirpdex/features/birds/data/models/media_mapping.dart';
import 'package:chirpdex/features/birds/data/repositories/bird_media_repositories.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockXenoCanto extends Mock implements XenoCantoApi;

class _MockINaturalist extends Mock implements INaturalistApi;

class _MockWikipedia extends Mock implements WikipediaApi;

class _Module extends BirdsDataModule;

/// Answers every request with [body] and remembers the last request.
final class _Adapter implements HttpClientAdapter {
  new(this.body);

  final Object body;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final ScientificName cardinal = ScientificName.create('Cardinalis cardinalis')
    .getOrElse((f) => fail('$f'));

AppConfig config({String key = ''}) => AppConfig.parse(
  appEnv: 'development',
  apiBaseUrl: '',
  sentryDsn: '',
  xenoCantoKey: key,
).getOrElse((f) => fail('$f'));

Map<String, Object?> xcRecording({
  String id = '1',
  String type = 'song',
  String q = 'A',
  String lic = '//creativecommons.org/licenses/by-nc-sa/4.0/',
  String rec = 'Sam',
  String large = '//xeno-canto.org/sounds/1-large.png',
}) => {
  'id': id,
  'file': 'https://xeno-canto.org/$id/download',
  'sono': {'med': '//xeno-canto.org/sounds/$id-med.png', 'large': large},
  'lic': lic,
  'type': type,
  'q': q,
  'length': '1:24',
  'rec': rec,
  'loc': 'Indiana',
  'cnt': 'United States',
};

Map<String, Object?> photo({String? license = 'cc-by-nc'}) => {
  'medium_url': 'https://static.inaturalist.org/photos/1/medium.jpg',
  'license_code': license,
  'attribution': '(c) Pat, some rights reserved (CC BY-NC)',
};

DioException dioError(int status) => DioException(
  requestOptions: RequestOptions(),
  type: DioExceptionType.badResponse,
  response: Response<Object>(
    requestOptions: RequestOptions(),
    statusCode: status,
  ),
);

void main() {
  group('MediaMapping', () {
    test('protocol-relative addresses get https', () {
      expect(
        MediaMapping.url('//xeno-canto.org/a.png').map((u) => u.toString()),
        const Some('https://xeno-canto.org/a.png'),
      );
      expect(MediaMapping.url('not a url'), const None());
    });

    test('lengths are m:ss or h:mm:ss', () {
      expect(MediaMapping.length('0:24'), const Some(Duration(seconds: 24)));
      expect(
        MediaMapping.length('1:02:03'),
        const Some(Duration(hours: 1, minutes: 2, seconds: 3)),
      );
      for (final bad in ['', '12', 'a:b', '1:2:3:4']) {
        expect(MediaMapping.length(bad), const None(), reason: bad);
      }
    });

    test('a recording needs an id, files, a recordist and a licence', () {
      Option<Recording> map(Map<String, Object?> json) =>
          MediaMapping.recording(XcRecordingDto.fromJson(json));
      final good = map(xcRecording()).getOrElse(() => fail('valid'));
      expect(good.lane, SoundLane.song);
      expect(good.length, const Duration(minutes: 1, seconds: 24));
      expect(
        good.place.map((p) => p.value),
        const Some('Indiana, United States'),
      );
      expect(
        good.sonogram.toString(),
        'https://xeno-canto.org/sounds/1-large.png',
      );
      expect(
        map(xcRecording(large: '')).map((r) => r.sonogram.toString()),
        const Some('https://xeno-canto.org/sounds/1-med.png'),
      );
      expect(map(xcRecording(id: 'x')), const None());
      expect(map(xcRecording(id: '0')), const None());
      expect(map(xcRecording(rec: '')), const None());
      expect(map(xcRecording(lic: 'unknown')), const None());
      expect(
        map({...xcRecording(), 'length': ''}).map((r) => r.length),
        const Some(Duration.zero),
      );
    });

    test('a photo needs an address, a credit and a CC licence', () {
      Option<BirdPhoto> map(Map<String, Object?> json) =>
          MediaMapping.photo(InatPhotoDto.fromJson(json));
      expect(map(photo()).isSome(), isTrue);
      expect(map(photo(license: null)), const None());
      expect(map({...photo(), 'medium_url': null}), const None());
      expect(map({...photo(), 'attribution': ''}), const None());
    });

    test('a summary is a standard article with text and an address', () {
      Option<BirdSummary> map(Map<String, Object?> json) =>
          MediaMapping.summary(WikiSummaryDto.fromJson(json));
      final article = {
        'type': 'standard',
        'extract': 'A bird.',
        'content_urls': {
          'desktop': {'page': 'https://en.wikipedia.org/wiki/Bird'},
        },
      };
      expect(map(article).map((s) => s.text.value), const Some('A bird.'));
      expect(map({...article, 'type': 'disambiguation'}), const None());
      expect(map({...article, 'extract': ''}), const None());
      expect(map({...article, 'content_urls': null}), const None());
    });

    test('each keeps only entries that decode and map', () {
      expect(
        MediaMapping.each<TaxonDto, int>(
          [
            {'id': 1, 'name': 'A b'},
            {'id': 'x'},
            'not an object',
            {'id': 2, 'name': 'C d'},
          ],
          TaxonDto.fromJson,
          (t) => t.id == 2 ? const None() : Some(t.id),
        ),
        [1],
      );
      expect(
        MediaMapping.each<TaxonDto, TaxonDto>(
          null,
          TaxonDto.fromJson,
          Some.new,
        ),
        isEmpty,
      );
      expect(MediaMapping.field({'a': 1}, 'a'), 1);
      expect(MediaMapping.field([1], 'a'), isNull);
    });
  });

  group('RecordingRepositoryImpl', () {
    late _MockXenoCanto api;

    setUp(() => api = _MockXenoCanto());

    test('without a key it asks nothing', () async {
      final result = await RecordingRepositoryImpl(
        api,
        config(),
      ).recordingsOf(cardinal);
      expect(
        result,
        left<MediaFailure, List<Recording>>(const MediaFailure.needsKey()),
      );
      verifyZeroInteractions(api);
    });

    test('asks by scientific name and sorts best rated first', () async {
      when(() => api.recordings(any(), any(), any())).thenAnswer(
        (_) async => {
          'recordings': [
            xcRecording(q: 'C'),
            xcRecording(id: '2', type: 'call'),
            xcRecording(id: '3', q: 'no score'),
            {'id': 'broken'},
          ],
        },
      );
      final recordings = (await GetRecordings(
        RecordingRepositoryImpl(api, config(key: 'abcdef123456')),
      )(cardinal)).getOrElse((f) => fail('$f'));
      expect(recordings.map((r) => r.id.value), [2, 1, 3]);
      expect(recordings.first.quality, RecordingQuality.a);
      verify(
        () => api.recordings(
          'sp:"Cardinalis cardinalis"',
          'abcdef123456',
          RecordingRepositoryImpl.pageSize,
        ),
      ).called(1);
    });

    test('a failed request is a network failure', () async {
      when(() => api.recordings(any(), any(), any())).thenThrow(dioError(500));
      final result = await RecordingRepositoryImpl(
        api,
        config(key: 'abcdef123456'),
      ).recordingsOf(cardinal);
      expect(result.getLeft().toNullable(), isA<MediaNetworkFailure>());
    });
  });

  group('PhotoRepositoryImpl', () {
    late _MockINaturalist api;

    setUp(() => api = _MockINaturalist());

    Map<String, Object?> taxa(List<Map<String, Object?>> results) => {
      'results': results,
    };

    test("uses the matching taxon's default photo", () async {
      when(() => api.searchTaxa(any())).thenAnswer(
        (_) async => taxa([
          {'id': 9, 'name': 'Cardinalis sinuatus', 'default_photo': photo()},
          {'id': 1, 'name': 'Cardinalis cardinalis', 'default_photo': photo()},
        ]),
      );
      final result = await GetPhoto(PhotoRepositoryImpl(api))(cardinal);
      expect(result.getOrElse((f) => fail('$f')).isSome(), isTrue);
      verifyNever(() => api.taxon(any()));
    });

    test('falls back to the first other photo with a CC licence', () async {
      when(() => api.searchTaxa(any())).thenAnswer(
        (_) async => taxa([
          {
            'id': 1,
            'name': 'Cardinalis cardinalis',
            'default_photo': photo(license: null),
          },
        ]),
      );
      when(() => api.taxon(1)).thenAnswer(
        (_) async => taxa([
          {
            'id': 1,
            'name': 'Cardinalis cardinalis',
            'taxon_photos': [
              {'photo': photo(license: null)},
              {'photo': photo(license: 'cc-by')},
            ],
          },
        ]),
      );
      final found = (await PhotoRepositoryImpl(api).photoOf(cardinal))
          .getOrElse((f) => fail('$f'))
          .getOrElse(() => fail('a photo'));
      expect(found.licence.label, 'CC BY');
    });

    test('none when nothing usable is found', () async {
      when(() => api.searchTaxa(any())).thenAnswer((_) async => taxa([]));
      expect(
        await PhotoRepositoryImpl(api).photoOf(cardinal),
        right<MediaFailure, Option<BirdPhoto>>(const None()),
      );
      when(() => api.searchTaxa(any())).thenAnswer(
        (_) async => taxa([
          {'id': 1, 'name': 'Cardinalis cardinalis'},
        ]),
      );
      when(() => api.taxon(1)).thenAnswer((_) async => taxa([]));
      expect(
        await PhotoRepositoryImpl(api).photoOf(cardinal),
        right<MediaFailure, Option<BirdPhoto>>(const None()),
      );
    });

    test('failed requests are network failures', () async {
      when(() => api.searchTaxa(any())).thenThrow(dioError(503));
      expect(
        (await PhotoRepositoryImpl(api).photoOf(cardinal)).isLeft(),
        isTrue,
      );
      when(() => api.searchTaxa(any())).thenAnswer(
        (_) async => taxa([
          {'id': 1, 'name': 'Cardinalis cardinalis'},
        ]),
      );
      when(() => api.taxon(1)).thenThrow(dioError(503));
      expect(
        (await PhotoRepositoryImpl(api).photoOf(cardinal)).isLeft(),
        isTrue,
      );
    });
  });

  group('SummaryRepositoryImpl', () {
    late _MockWikipedia api;

    setUp(() => api = _MockWikipedia());

    test('looks the article up by scientific name', () async {
      when(() => api.summary(any())).thenAnswer(
        (_) async => {
          'type': 'standard',
          'extract': 'A bird.',
          'content_urls': {
            'desktop': {'page': 'https://en.wikipedia.org/wiki/Bird'},
          },
        },
      );
      final result = await GetSummary(SummaryRepositoryImpl(api))(cardinal);
      expect(result.getOrElse((f) => fail('$f')).isSome(), isTrue);
      verify(() => api.summary('Cardinalis_cardinalis')).called(1);
    });

    test('no article, or an odd answer, is none', () async {
      when(() => api.summary(any())).thenThrow(dioError(404));
      expect(
        await SummaryRepositoryImpl(api).summaryOf(cardinal),
        right<MediaFailure, Option<BirdSummary>>(const None()),
      );
      when(() => api.summary(any())).thenAnswer((_) async => [1, 2]);
      expect(
        await SummaryRepositoryImpl(api).summaryOf(cardinal),
        right<MediaFailure, Option<BirdSummary>>(const None()),
      );
      when(() => api.summary(any())).thenAnswer((_) async => {'type': 1});
      expect(
        await SummaryRepositoryImpl(api).summaryOf(cardinal),
        right<MediaFailure, Option<BirdSummary>>(const None()),
      );
    });

    test('another failure is a network failure', () async {
      when(() => api.summary(any())).thenThrow(dioError(500));
      expect(
        (await SummaryRepositoryImpl(api).summaryOf(cardinal)).isLeft(),
        isTrue,
      );
    });
  });

  group('the API clients', () {
    test('ask the right addresses on the public-API Dio', () async {
      final adapter = _Adapter(<String, Object>{});
      final dio = Dio()..httpClientAdapter = adapter;
      final module = _Module();

      await module.xenoCantoApi(dio).recordings('sp:"A b"', 'k', 100);
      expect(
        adapter.last?.uri.toString(),
        'https://xeno-canto.org/api/3/recordings?query=sp%3A%22A+b%22&key=k&per_page=100',
      );

      await module.iNaturalistApi(dio).searchTaxa('A b');
      expect(adapter.last?.uri.host, 'api.inaturalist.org');
      expect(adapter.last?.uri.queryParameters, {
        'q': 'A b',
        'rank': 'species',
        'is_active': 'true',
        'per_page': '10',
      });
      await module.iNaturalistApi(dio).taxon(7);
      expect(adapter.last?.uri.path, '/v1/taxa/7');

      await module.wikipediaApi(dio).summary('A_b');
      expect(
        adapter.last?.uri.toString(),
        'https://en.wikipedia.org/api/rest_v1/page/summary/A_b',
      );
    });
  });
}
