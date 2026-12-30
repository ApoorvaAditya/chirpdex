import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/value_objects/credit.dart';
import 'package:chirpdex/features/birds/domain/value_objects/licence.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_id.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recording.freezed.dart';

/// One recording of a bird from xeno-canto.
@freezed
abstract class Recording with _$Recording {
  /// Creates a recording from already-validated parts.
  const factory({
    required RecordingId id,
    required SoundLane lane,

    /// The kinds of sound as the recordist tagged them, such as
    /// `alarm call`.
    required Option<Credit> kinds,
    required RecordingQuality quality,
    required Duration length,
    required HttpUrl audio,
    required HttpUrl sonogram,
    required Credit recordist,
    required Licence licence,

    /// Where it was recorded, such as `Indiana, United States`.
    required Option<Credit> place,
  }) = _Recording;
}
