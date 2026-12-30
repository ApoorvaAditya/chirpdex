import 'package:app_core/app_core.dart';
import 'package:chirpdex/config/app_config.dart';
import 'package:chirpdex/features/birds/data/datasources/media_apis.dart';
import 'package:chirpdex/features/birds/data/models/media_dtos.dart';
import 'package:chirpdex/features/birds/data/models/media_mapping.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/repositories/i_bird_media_repository.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:chirpdex/infrastructure/network/guard_network.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// [IRecordingRepository] over xeno-canto. Without a key (see
/// `config/README.md`) it asks nothing and answers
/// [MediaFailure.needsKey].
@LazySingleton(as: IRecordingRepository)
final class RecordingRepositoryImpl implements IRecordingRepository {
  /// Creates the repository.
  const new(this._api, this._config);

  /// How many recordings one request asks for.
  static const int pageSize = 100;

  final XenoCantoApi _api;
  final AppConfig _config;

  @override
  Future<Either<MediaFailure, List<Recording>>> recordingsOf(
    ScientificName bird,
  ) => _config.xenoCantoKey.match(
    () async => left(const MediaFailure.needsKey()),
    (key) async =>
        (await guardNetwork(
              () => _api.recordings('sp:"${bird.value}"', key.value, pageSize),
            ))
            .mapLeft(MediaFailure.network)
            .map(
              (json) => MediaMapping.each(
                MediaMapping.field(json, 'recordings'),
                XcRecordingDto.fromJson,
                MediaMapping.recording,
              )..sort((a, b) => a.quality.index.compareTo(b.quality.index)),
            ),
  );
}

/// [IPhotoRepository] over iNaturalist: the taxon's default photo when its
/// licence is Creative Commons, otherwise the first of its other photos that
/// is.
@LazySingleton(as: IPhotoRepository)
final class PhotoRepositoryImpl implements IPhotoRepository {
  /// Creates the repository.
  const new(this._api);

  final INaturalistApi _api;

  @override
  Future<Either<MediaFailure, Option<BirdPhoto>>> photoOf(
    ScientificName bird,
  ) async {
    final found = (await guardNetwork(() => _api.searchTaxa(bird.value)))
        .mapLeft(MediaFailure.network)
        .map(
          (json) => MediaMapping.each<TaxonDto, TaxonDto>(
            MediaMapping.field(json, 'results'),
            TaxonDto.fromJson,
            Some.new,
          ).where((t) => t.name.toLowerCase() == bird.value.toLowerCase()),
        );
    return switch (found) {
      Left(:final value) => left(value),
      Right(:final value) => switch (value.firstOrNull) {
        null => right(const None()),
        final taxon => switch (Option.fromNullable(taxon.defaultPhoto)
            .flatMap(MediaMapping.photo)) {
          final Some<BirdPhoto> photo => right(photo),
          None() => await _otherPhoto(taxon.id),
        },
      },
    };
  }

  Future<Either<MediaFailure, Option<BirdPhoto>>> _otherPhoto(int id) async =>
      (await guardNetwork(() => _api.taxon(id)))
          .mapLeft(MediaFailure.network)
          .map(
            (json) => Option.fromNullable(
              MediaMapping.each<TaxonDto, TaxonDto>(
                    MediaMapping.field(json, 'results'),
                    TaxonDto.fromJson,
                    Some.new,
                  )
                  .expand<TaxonPhotoDto>((taxon) => taxon.taxonPhotos)
                  .map((entry) => MediaMapping.photo(entry.photo))
                  .whereType<Some<BirdPhoto>>()
                  .firstOrNull,
            ).flatMap<BirdPhoto>((photo) => photo),
          );
}

/// [ISummaryRepository] over Wikipedia. The article is looked up by the
/// scientific name, which Wikipedia redirects to the bird's article.
@LazySingleton(as: ISummaryRepository)
final class SummaryRepositoryImpl implements ISummaryRepository {
  /// Creates the repository.
  const new(this._api);

  final WikipediaApi _api;

  @override
  Future<Either<MediaFailure, Option<BirdSummary>>> summaryOf(
    ScientificName bird,
  ) async => switch (await guardNetwork(
    () => _api.summary(bird.value.replaceAll(' ', '_')),
  )) {
    Right(value: final Map<String, dynamic> json) => right(
      Option.tryCatch(
        () => WikiSummaryDto.fromJson(json),
      ).flatMap(MediaMapping.summary),
    ),
    Right() => right(const None()),
    Left(value: NetworkNotFound()) => right(const None()),
    Left(:final value) => left(MediaFailure.network(value)),
  };
}
