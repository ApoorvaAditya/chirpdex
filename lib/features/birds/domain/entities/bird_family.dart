import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/value_objects/english_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_family.freezed.dart';

/// A bird family, such as the owls (Strigidae).
@freezed
abstract class BirdFamily with _$BirdFamily {
  /// Creates a family from already-validated parts.
  const factory({
    required FamilyNumber number,
    required FamilyName scientific,
    required EnglishName english,
  }) = _BirdFamily;

  const new _();

  /// Whether [query] finds this family by its English or scientific name.
  bool matches(SearchText query) =>
      query.finds(SearchText.of(english.value)) ||
      query.finds(SearchText.of(scientific.value));
}
