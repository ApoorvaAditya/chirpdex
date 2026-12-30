import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dex_number.freezed.dart';

/// A bird's number in Chirpdex: its place in the bundled species list, in
/// taxonomic order, from 1 to [max].
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class DexNumber with _$DexNumber implements Comparable<DexNumber> {
  const new _();

  const factory _internal(int value) = _DexNumber;

  /// The highest number (five digits; about 11,000 are used).
  static const int max = 99999;

  /// Validates [input].
  static Either<ValueFailure<int>, DexNumber> create(int input) =>
      switch (input) {
        < 1 => left(ValueFailure.belowMinimum(failedValue: input, min: 1)),
        > max => left(ValueFailure.aboveMaximum(failedValue: input, max: max)),
        _ => right(DexNumber._internal(input)),
      };

  /// The number as shown on tiles and pages: five digits, such as `09412`.
  ///
  /// It names a bird like a catalogue number, so it is not formatted for the
  /// locale.
  String get digits => '$value'.padLeft(5, '0');

  @override
  int compareTo(DexNumber other) => value.compareTo(other.value);
}
