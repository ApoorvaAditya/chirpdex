import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recording_id.freezed.dart';

/// A xeno-canto catalogue number: a positive integer, written `XC1234`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class RecordingId with _$RecordingId {
  const new _();

  const factory _internal(int value) = _RecordingId;

  /// Validates [input].
  static Either<ValueFailure<int>, RecordingId> create(int input) => input >= 1
      ? right(RecordingId._internal(input))
      : left(ValueFailure.belowMinimum(failedValue: input, min: 1));

  /// The catalogue number as xeno-canto writes it, such as `XC1234`. The
  /// licences ask for it in the credit line.
  String get catalogue => 'XC$value';
}
