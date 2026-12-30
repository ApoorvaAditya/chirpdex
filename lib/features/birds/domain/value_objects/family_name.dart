import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'family_name.freezed.dart';

/// A bird family's scientific name, which always ends in `-idae`, such as
/// `Cardinalidae`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FamilyName with _$FamilyName {
  const new _();

  const factory _internal(String value) = _FamilyName;

  static final RegExp _pattern = RegExp(r'^[A-Z][a-z]+idae$');

  /// Validates [input].
  static Either<ValueFailure<String>, FamilyName> create(String input) {
    final tidy = input.trim();
    return _pattern.hasMatch(tidy)
        ? right(FamilyName._internal(tidy))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }
}
