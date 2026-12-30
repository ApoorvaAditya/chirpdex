import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit.freezed.dart';

/// A short line of text from a source: who made a recording or photo, or
/// where a recording was made. Trimmed, single spaces, 1 to [maxLength]
/// characters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class Credit with _$Credit {
  const new _();

  const factory _internal(String value) = _Credit;

  /// Longest allowed line.
  static const int maxLength = 200;

  /// Validates [input].
  static Either<ValueFailure<String>, Credit> create(String input) {
    final tidy = input.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (tidy.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: input));
    }
    if (tidy.length > maxLength) {
      return left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      );
    }
    return right(Credit._internal(tidy));
  }
}
