import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'english_name.freezed.dart';

/// An English name of a species or family, such as `Northern Cardinal` or
/// `Cardinals, Grosbeaks & Allies`: 1 to [maxLength] characters, trimmed,
/// with single spaces.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class EnglishName with _$EnglishName {
  const new _();

  const factory _internal(String value) = _EnglishName;

  /// Longest allowed name.
  static const int maxLength = 80;

  /// Validates [input].
  static Either<ValueFailure<String>, EnglishName> create(String input) {
    final tidy = input.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (tidy.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: input));
    }
    if (tidy.length > maxLength) {
      return left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      );
    }
    return right(EnglishName._internal(tidy));
  }
}
