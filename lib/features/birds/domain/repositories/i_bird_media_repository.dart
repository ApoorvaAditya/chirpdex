import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Recordings from xeno-canto. Never throws.
abstract interface class IRecordingRepository {
  /// The recordings of [bird], best rated first (possibly none).
  @useResult
  Future<Either<MediaFailure, List<Recording>>> recordingsOf(
    ScientificName bird,
  );
}

/// Photos from iNaturalist. Never throws.
abstract interface class IPhotoRepository {
  /// A photo of [bird] under a usable licence, if iNaturalist has one.
  @useResult
  Future<Either<MediaFailure, Option<BirdPhoto>>> photoOf(ScientificName bird);
}

/// Descriptions from Wikipedia. Never throws.
abstract interface class ISummaryRepository {
  /// The opening of [bird]'s English Wikipedia article, if there is one.
  @useResult
  Future<Either<MediaFailure, Option<BirdSummary>>> summaryOf(
    ScientificName bird,
  );
}
