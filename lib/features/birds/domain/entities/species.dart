import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_family.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/english_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'species.freezed.dart';

/// A bird species and the family it belongs to.
@freezed
abstract class Species with _$Species {
  /// Creates a species from already-validated parts.
  const factory({
    required DexNumber dex,
    required ScientificName scientific,
    required EnglishName english,
    required BirdFamily family,
  }) = _Species;

  const new _();

  /// Whether [query] finds this bird: by a word of its English or scientific
  /// name, or by its family.
  bool matches(SearchText query) =>
      query.finds(SearchText.of(english.value)) ||
      query.finds(SearchText.of(scientific.value)) ||
      family.matches(query);
}
