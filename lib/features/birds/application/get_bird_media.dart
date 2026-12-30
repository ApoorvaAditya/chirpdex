import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/repositories/i_bird_media_repository.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Loads a bird's recordings, best rated first.
@injectable
class GetRecordings
    implements UseCase<MediaFailure, List<Recording>, ScientificName> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IRecordingRepository _repository;

  @override
  Future<Either<MediaFailure, List<Recording>>> call(ScientificName params) =>
      _repository.recordingsOf(params);
}

/// Loads a photo of a bird.
@injectable
class GetPhoto
    implements UseCase<MediaFailure, Option<BirdPhoto>, ScientificName> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IPhotoRepository _repository;

  @override
  Future<Either<MediaFailure, Option<BirdPhoto>>> call(ScientificName params) =>
      _repository.photoOf(params);
}

/// Loads the opening of a bird's Wikipedia article.
@injectable
class GetSummary
    implements UseCase<MediaFailure, Option<BirdSummary>, ScientificName> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ISummaryRepository _repository;

  @override
  Future<Either<MediaFailure, Option<BirdSummary>>> call(
    ScientificName params,
  ) => _repository.summaryOf(params);
}
