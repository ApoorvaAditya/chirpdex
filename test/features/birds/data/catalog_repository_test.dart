import 'dart:convert';
import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/application/get_catalog.dart';
import 'package:chirpdex/features/birds/data/repositories/catalog_repository_impl.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogger extends Mock implements AppLogger;

final class _Assets implements AssetReader {
  new(this.text);

  final Option<String> text;
  int reads = 0;

  @override
  Future<Option<String>> readText(String key) async {
    reads++;
    return key == CatalogRepositoryImpl.assetKey ? text : const None();
  }
}

Map<String, Object?> _file({
  Object? families,
  Object? species,
  Object? schemaVersion = 1,
}) => {
  'schemaVersion': schemaVersion,
  'families':
      families ??
      [
        {'scientific': 'Strigidae', 'english': 'Owls'},
        {'scientific': 'Cardinalidae', 'english': 'Cardinals'},
      ],
  'species':
      species ??
      [
        {'family': 1, 'scientific': 'Bubo virginianus', 'english': 'Great Owl'},
        {'family': 2, 'scientific': 'Cardinalis cardinalis', 'english': 'Red'},
      ],
};

void main() {
  late _MockLogger logger;

  setUp(() => logger = _MockLogger());

  Future<Either<CatalogFailure, Catalog>> load(Object? json) =>
      CatalogRepositoryImpl(
        _Assets(Some(json is String ? json : jsonEncode(json))),
        logger,
      ).load();

  test(
    'reads families and birds; dex numbers are places in the file',
    () async {
      final catalog = (await load(_file())).getOrElse((f) => fail('$f'));
      expect(catalog.families.length, 2);
      expect(catalog.species.items.map((b) => b.dex.value), [1, 2]);
      expect(catalog.species.items.last.family.english.value, 'Cardinals');
    },
  );

  test(
    'a bad bird is left out and logged; the others keep their numbers',
    () async {
      final catalog = (await load(
        _file(
          species: [
            {'family': 1, 'scientific': 'Bubo virginianus', 'english': 'Owl'},
            {'family': 1, 'scientific': 'not a name', 'english': 'Bad'},
            {'family': 9, 'scientific': 'Strix aluco', 'english': 'No family'},
            {'family': 1},
            'not an object',
            {
              'family': 2,
              'scientific': 'Cardinalis cardinalis',
              'english': 'C',
            },
          ],
        ),
      )).getOrElse((f) => fail('$f'));
      expect(catalog.species.items.map((b) => b.dex.value), [1, 6]);
      verify(
        () => logger.warning('Bird left out', fields: any(named: 'fields')),
      ).called(4);
    },
  );

  test('a missing or unreadable file is unreadable', () async {
    final missing = await CatalogRepositoryImpl(
      _Assets(const None()),
      logger,
    ).load();
    expect(
      missing,
      left<CatalogFailure, Catalog>(const CatalogFailure.unreadable()),
    );
    expect(
      await load('not json'),
      left<CatalogFailure, Catalog>(const CatalogFailure.unreadable()),
    );
    verify(
      () => logger.error('Bird list unusable', fields: any(named: 'fields')),
    ).called(2);
  });

  test('a file that breaks the rules is invalid', () async {
    const invalid = CatalogFailure.invalid();
    for (final file in [
      _file(schemaVersion: 2),
      _file(families: 'none'),
      _file(
        families: [
          {'scientific': 'Strigiformes', 'english': 'Not a family'},
        ],
      ),
      _file(families: ['x']),
      _file(species: 'none'),
      _file(species: <Object>[]),
    ]) {
      expect(await load(file), left<CatalogFailure, Catalog>(invalid));
    }
  });

  test('the file is read once', () async {
    final assets = _Assets(Some(jsonEncode(_file())));
    final repository = CatalogRepositoryImpl(assets, logger);
    final catalog = (await GetCatalog(repository)(const NoParams()))
        .getOrElse((f) => fail('$f'));
    expect(catalog.species.length, 2);
    await repository.load();
    expect(assets.reads, 1);
  });

  test('the bundled file is valid, with no bird left out', () async {
    final text = File(CatalogRepositoryImpl.assetKey).readAsStringSync();
    final catalog = (await load(text)).getOrElse((f) => fail('$f'));
    final raw = jsonDecode(text) as Map<String, Object?>;
    expect(catalog.species.length, (raw['species']! as List).length);
    expect(catalog.families.length, (raw['families']! as List).length);
    verifyNever(() => logger.warning(any(), fields: any(named: 'fields')));
  });
}
