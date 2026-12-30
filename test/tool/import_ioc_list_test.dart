import 'package:flutter_test/flutter_test.dart';

// The tool lives in tool/, outside this package's lib.
import '../../tool/import_ioc_list.dart';

void main() {
  test('parses quoted fields, doubled quotes and line breaks', () {
    expect(parseCsv('\uFEFFa,"b, c","say ""hi"""\r\n\nd,"e\nf",\n'), [
      ['a', 'b, c', 'say "hi"'],
      ['d', 'e\nf', ''],
    ]);
  });

  test('reads one row per species, leaving out extinct ones', () {
    const csv = '''
Family (Scientific),Family (English),Genus,Species (Scientific),Species (English),Extinct
Strigidae,Owls,Bubo,virginianus,Great Horned Owl,
Strigidae,Owls,Strix,aluco,Tawny Owl,
Strigidae,Owls,Ninox,albaria,Lord Howe Boobook,yes
Cardinalidae,"Cardinals, Grosbeaks & Allies",Cardinalis,Cardinalis cardinalis,Northern Cardinal,
''';
    final result = convertIocCsv(csv, version: '15.1');
    expect(result, isA<ImportDone>());
    final done = result as ImportDone;
    expect(done.families, 2);
    expect(done.species, 3);
    expect(done.json['families'], [
      {'scientific': 'Strigidae', 'english': 'Owls'},
      {
        'scientific': 'Cardinalidae',
        'english': 'Cardinals, Grosbeaks & Allies',
      },
    ]);
    expect((done.json['species']! as List).last, {
      'family': 2,
      'scientific': 'Cardinalis cardinalis',
      'english': 'Northern Cardinal',
    });
    expect(done.json['source'], contains('15.1'));
  });

  test('reads the ranked master list, leaving out subspecies', () {
    const csv = '''
Rank,Scientific Name,English Name
ORDER,STRIGIFORMES,
Family,Strigidae,Owls
Genus,Bubo,
Species,virginianus,Great Horned Owl
ssp,virginianus,
Species,†extinctus,Gone Owl
Family,Tytonidae,
Genus,Tyto,
Species,Tyto alba,Western Barn Owl
''';
    final done = convertIocCsv(csv) as ImportDone;
    expect(done.json['species'], [
      {
        'family': 1,
        'scientific': 'Bubo virginianus',
        'english': 'Great Horned Owl',
      },
      {'family': 2, 'scientific': 'Tyto alba', 'english': 'Western Barn Owl'},
    ]);
    expect((done.json['families']! as List).last, {
      'scientific': 'Tytonidae',
      'english': 'Tytonidae',
    }, reason: 'a family without an English name keeps its scientific one');
  });

  test('says what is wrong with a file it cannot read', () {
    expect(convertIocCsv(''), isA<ImportError>());
    expect(
      (convertIocCsv('Rank,Name\nFamily,Strigidae') as ImportError).message,
      contains('Scientific Name'),
    );
    expect(
      (convertIocCsv('Order,Name\nx,y') as ImportError).message,
      contains('family'),
    );
    expect(
      convertIocCsv('Family,Species,English name\nStrigidae,Bad,Owl'),
      isA<ImportError>(),
    );
  });
}
