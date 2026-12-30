import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chirpdex/design_system/network_picture.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/value_objects/credit.dart';
import 'package:chirpdex/features/birds/domain/value_objects/licence.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_id.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

/// A [CatalogBloc] whose state the test sets.
class MockCatalogBloc extends MockBloc<CatalogEvent, CatalogState>
    implements CatalogBloc;

/// A [BirdBloc] whose state the test sets.
class MockBirdBloc extends MockBloc<BirdEvent, BirdState> implements BirdBloc;

/// A cache whose every download fails, so pictures show their error state
/// without the network or the disk.
class FailingCacheManager extends Mock implements BaseCacheManager {
  @override
  Stream<FileResponse> getFileStream(
    String url, {
    String? key,
    Map<String, String>? headers,
    bool? withProgress,
  }) => Stream.error(StateError('offline'));
}

/// [child] with pictures that never load.
Widget withPictures(Widget child) =>
    PictureCache(manager: FailingCacheManager(), child: child);

/// A valid [Credit].
Credit creditOf(String text) =>
    Credit.create(text).getOrElse((f) => fail('$f'));

/// CC BY-NC-SA 4.0.
final Licence byNcSa = Licence.fromUrl(
  '//creativecommons.org/licenses/by-nc-sa/4.0/',
).getOrElse(() => fail('valid licence'));

/// A recording in [lane], rated [quality].
Recording recordingOf(
  int id, {
  SoundLane lane = SoundLane.song,
  RecordingQuality quality = RecordingQuality.a,
  Option<Credit>? kinds,
  Option<Credit>? place,
}) => Recording(
  id: RecordingId.create(id).getOrElse((f) => fail('$f')),
  lane: lane,
  kinds: kinds ?? Some(creditOf(lane.name)),
  quality: quality,
  length: const Duration(seconds: 84),
  audio: httpUrlOf('https://xeno-canto.org/$id/download'),
  sonogram: httpUrlOf('https://xeno-canto.org/sounds/$id-med.png'),
  recordist: creditOf('Sam Recordist'),
  licence: byNcSa,
  place: place ?? Some(creditOf('Indiana, United States')),
);

/// A photo with a credit line.
final BirdPhoto samplePhoto = BirdPhoto(
  url: httpUrlOf('https://static.inaturalist.org/photos/1/medium.jpg'),
  credit: creditOf('(c) Pat Photographer, some rights reserved (CC BY-NC)'),
  licence: Licence.fromCode('cc-by-nc').getOrElse(() => fail('valid')),
);

/// The opening of an article.
final BirdSummary sampleSummary = BirdSummary(
  text: SummaryText.create(
    'The northern cardinal is a bird in the genus Cardinalis.',
  ).getOrElse(() => fail('valid')),
  article: httpUrlOf('https://en.wikipedia.org/wiki/Northern_cardinal'),
);

/// A full bird page for [northernCardinal].
BirdPage fullPage({
  MediaSection<List<Recording>>? recordings,
  MediaSection<Option<BirdPhoto>>? photo,
  MediaSection<Option<BirdSummary>>? summary,
}) => BirdPage(
  bird: northernCardinal,
  recordings:
      recordings ??
      MediaSection.loaded([
        recordingOf(1),
        recordingOf(2, lane: SoundLane.call, quality: RecordingQuality.b),
        recordingOf(
          3,
          lane: SoundLane.other,
          quality: RecordingQuality.unrated,
        ),
      ]),
  photo: photo ?? MediaSection.loaded(Some(samplePhoto)),
  summary: summary ?? MediaSection.loaded(Some(sampleSummary)),
);

/// A network failure for media.
const NetworkFailure offline = NetworkFailure.noConnection();
