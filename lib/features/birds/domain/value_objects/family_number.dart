import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'family_number.freezed.dart';

/// A bird family's place in taxonomic order, from 1 to [max]. It also picks
/// the family's colour.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FamilyNumber with _$FamilyNumber {
  const new _();

  const factory _internal(int value) = _FamilyNumber;

  /// The highest number (about 250 families exist).
  static const int max = 999;

  /// Validates [input].
  static Either<ValueFailure<int>, FamilyNumber> create(int input) =>
      switch (input) {
        < 1 => left(ValueFailure.belowMinimum(failedValue: input, min: 1)),
        > max => left(ValueFailure.aboveMaximum(failedValue: input, max: max)),
        _ => right(FamilyNumber._internal(input)),
      };
}
