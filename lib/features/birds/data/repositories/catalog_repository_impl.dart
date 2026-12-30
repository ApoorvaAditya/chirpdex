import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/data/models/catalog_dto.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_family.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:chirpdex/features/birds/domain/repositories/i_catalog_repository.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/english_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// [ICatalogRepository] over the bundled `assets/taxonomy/birds.json`.
///
/// A bird's dex number is its place in the file's species list, counting
/// from 1, so it stays the same when another entry is unreadable. Such an
/// entry is left out and logged; a family that cannot be read makes the
/// whole file invalid, because the birds' family numbers point into that
/// list. See `docs/bird-data.md`.
@LazySingleton(as: ICatalogRepository)
final class CatalogRepositoryImpl implements ICatalogRepository {
  /// Creates the repository.
  new(this._assets, this._logger);

  /// Where the bird list is bundled.
  static const String assetKey = 'assets/taxonomy/birds.json';

  /// The file layout this code reads.
  static const int schemaVersion = 1;

  final AssetReader _assets;
  final AppLogger _logger;

  Future<Either<CatalogFailure, Catalog>>? _loaded;

  @override
  Future<Either<CatalogFailure, Catalog>> load() => _loaded ??= _read();

  Future<Either<CatalogFailure, Catalog>> _read() async {
    final result = (await _assets.readText(assetKey))
        .flatMap(decodeJsonObject)
        .toEither(() => const CatalogFailure.unreadable())
        .flatMap(_decode);
    if (result case Left(:final value)) {
      _logger.error('Bird list unusable', fields: {'failure': '$value'});
    }
    return result;
  }

  Either<CatalogFailure, Catalog> _decode(Map<String, dynamic> json) {
    if (json['schemaVersion'] != schemaVersion) {
      return left(const CatalogFailure.invalid());
    }
    final families = switch (json['families']) {
      final List<dynamic> raw => Option.sequenceList([
        for (final (index, item) in raw.indexed) _family(index + 1, item),
      ]),
      _ => const Option<List<BirdFamily>>.none(),
    };
    return families
        .flatMap(
          (families) => Catalog.create(
            families: families,
            species: _species(json['species'], families),
          ),
        )
        .toEither(() => const CatalogFailure.invalid());
  }

  static Option<BirdFamily> _family(int number, Object? item) =>
      switch (item) {
        final Map<String, dynamic> json => Option.tryCatch(
          () => FamilyDto.fromJson(json),
        ),
        _ => const Option<FamilyDto>.none(),
      }.flatMap(
        (dto) => FamilyNumber.create(number).toOption().flatMap(
          (number) => FamilyName.create(dto.scientific).toOption().flatMap(
            (scientific) => EnglishName.create(dto.english).toOption().map(
              (english) => BirdFamily(
                number: number,
                scientific: scientific,
                english: english,
              ),
            ),
          ),
        ),
      );

  List<Species> _species(Object? raw, List<BirdFamily> families) {
    final items = switch (raw) {
      final List<dynamic> list => list,
      _ => const <dynamic>[],
    };
    final species = <Species>[];
    for (final (index, item) in items.indexed) {
      switch (_bird(index + 1, item, families)) {
        case Some(:final value):
          species.add(value);
        case None():
          _logger.warning('Bird left out', fields: {'dex': index + 1});
      }
    }
    return species;
  }

  static Option<Species> _bird(
    int dex,
    Object? item,
    List<BirdFamily> families,
  ) =>
      switch (item) {
        final Map<String, dynamic> json => Option.tryCatch(
          () => SpeciesDto.fromJson(json),
        ),
        _ => const Option<SpeciesDto>.none(),
      }.flatMap(
        (dto) => DexNumber.create(dex).toOption().flatMap(
          (dex) =>
              Option.fromPredicate(
                dto.family,
                (n) => n >= 1 && n <= families.length,
              ).flatMap(
                (number) =>
                    ScientificName.create(dto.scientific).toOption().flatMap(
                      (scientific) =>
                          EnglishName.create(dto.english).toOption().map(
                            (english) => Species(
                              dex: dex,
                              scientific: scientific,
                              english: english,
                              family: families[number - 1],
                            ),
                          ),
                    ),
              ),
        ),
      );
}
