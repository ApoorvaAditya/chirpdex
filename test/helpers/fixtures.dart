import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_family.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/english_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

/// A valid [HttpUrl]; fails the test if [url] is invalid.
HttpUrl httpUrlOf(String url) =>
    HttpUrl.create(url).getOrElse((f) => fail('$f'));

/// The family numbered [number].
BirdFamily familyOf(int number, String scientific, String english) =>
    BirdFamily(
      number: FamilyNumber.create(number).getOrElse((f) => fail('$f')),
      scientific: FamilyName.create(scientific).getOrElse((f) => fail('$f')),
      english: EnglishName.create(english).getOrElse((f) => fail('$f')),
    );

/// The bird numbered [dex], of [family].
Species birdOf(int dex, String scientific, String english, BirdFamily family) =>
    Species(
      dex: DexNumber.create(dex).getOrElse((f) => fail('$f')),
      scientific: ScientificName.create(scientific)
          .getOrElse((f) => fail('$f')),
      english: EnglishName.create(english).getOrElse((f) => fail('$f')),
      family: family,
    );

/// Owls.
final BirdFamily owls = familyOf(1, 'Strigidae', 'Owls');

/// Cardinals.
final BirdFamily cardinals = familyOf(2, 'Cardinalidae', 'Cardinals & Allies');

/// A great horned owl, number 1.
final Species greatHornedOwl = birdOf(
  1,
  'Bubo virginianus',
  'Great Horned Owl',
  owls,
);

/// A tawny owl, number 2.
final Species tawnyOwl = birdOf(2, 'Strix aluco', 'Tawny Owl', owls);

/// A northern cardinal, number 4 (number 3 was left out of the file).
final Species northernCardinal = birdOf(
  4,
  'Cardinalis cardinalis',
  'Northern Cardinal',
  cardinals,
);

/// A small valid catalog: two families, three birds.
final Catalog sampleCatalog = Catalog.create(
  families: [owls, cardinals],
  species: [greatHornedOwl, tawnyOwl, northernCardinal],
).getOrElse(() => fail('sample catalog is valid'));

/// `Some` of a value, for expectations.
Option<T> some<T>(T value) => Some(value);
