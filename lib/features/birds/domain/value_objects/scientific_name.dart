import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'scientific_name.freezed.dart';

/// A species' scientific name: a capitalised genus and a lower-case species
/// epithet, such as `Cardinalis cardinalis`. Extra spaces are removed.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ScientificName with _$ScientificName {
  const new _();

  const factory _internal(String value) = _ScientificName;

  static final RegExp _pattern = RegExp(r'^[A-Z][a-z]+ [a-z]+(-[a-z]+)?$');

  /// Validates [input].
  static Either<ValueFailure<String>, ScientificName> create(String input) {
    final tidy = input.trim().replaceAll(RegExp(r'\s+'), ' ');
    return _pattern.hasMatch(tidy)
        ? right(ScientificName._internal(tidy))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }

  /// The genus, such as `Cardinalis`.
  String get genus => value.split(' ').first;

  /// The species epithet, such as `cardinalis`.
  String get epithet => value.split(' ').last;
}
