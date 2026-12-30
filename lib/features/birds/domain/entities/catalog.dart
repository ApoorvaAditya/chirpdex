import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_family.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog.freezed.dart';

/// Every bird Chirpdex knows, in taxonomic order, and their families.
///
/// Only [create] makes one, and it checks what the screens rely on: there is
/// at least one family and one bird, families are numbered 1, 2, 3, ... in
/// order, dex numbers only go up, and every bird's family is in the list.
///
/// `copyWith` is disabled: it would let callers skip those rules.
@Freezed(copyWith: false)
abstract class Catalog with _$Catalog {
  const new _();

  const factory _internal({
    required NonEmptyList<BirdFamily> families,
    required NonEmptyList<Species> species,
  }) = _Catalog;

  /// `None` when the lists break a rule above.
  static Option<Catalog> create({
    required List<BirdFamily> families,
    required List<Species> species,
  }) {
    final numbered = families.indexed.every(
      (entry) => entry.$2.number.value == entry.$1 + 1,
    );
    final known = families.toSet();
    final ordered = species.indexed.every(
      (entry) =>
          entry.$1 == 0 ||
          entry.$2.dex.compareTo(species[entry.$1 - 1].dex) > 0,
    );
    final belong = species.every((bird) => known.contains(bird.family));
    if (!numbered || !ordered || !belong) return const None();
    return NonEmptyList.fromList(families).flatMap(
      (families) => NonEmptyList.fromList(species).map(
        (species) => Catalog._internal(families: families, species: species),
      ),
    );
  }

  /// The family numbered [number], if there is one.
  Option<BirdFamily> family(FamilyNumber number) => Option.fromPredicate(
    number.value,
    (n) => n <= families.length,
  ).map((n) => families.items[n - 1]);

  /// The bird numbered [dex], if there is one.
  Option<Species> bird(DexNumber dex) => Option.fromNullable(
    species.items.where((bird) => bird.dex == dex).firstOrNull,
  );

  /// The birds of [family], in dex order.
  List<Species> birdsOf(BirdFamily family) =>
      species.items.where((bird) => bird.family == family).toList();

  /// Every bird sorted by English name.
  List<Species> get alphabetical => species.items.toList()
    ..sort(
      (a, b) =>
          SearchText.of(a.english.value)
              .compareTo(SearchText.of(b.english.value)),
    );

  /// The birds [query] finds, in dex order. Empty finds all of them.
  List<Species> search(SearchText query) =>
      species.items.where((bird) => bird.matches(query)).toList();
}
