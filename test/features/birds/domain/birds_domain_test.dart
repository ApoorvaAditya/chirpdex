import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/value_objects/credit.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/english_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/licence.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_id.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/scientific_name.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('DexNumber', () {
    test('is 1 to 99999 and shows five digits', () {
      expect(DexNumber.create(0).isLeft(), isTrue);
      expect(DexNumber.create(100000).isLeft(), isTrue);
      final dex = DexNumber.create(42).getOrElse((f) => fail('$f'));
      expect(dex.digits, '00042');
      expect(dex.value, 42);
      expect(
        dex.compareTo(DexNumber.create(43).getOrElse((f) => fail('$f'))),
        lessThan(0),
      );
    });
  });

  test('FamilyNumber is 1 to 999', () {
    expect(FamilyNumber.create(0).isLeft(), isTrue);
    expect(FamilyNumber.create(1000).isLeft(), isTrue);
    expect(FamilyNumber.create(250).isRight(), isTrue);
  });

  group('ScientificName', () {
    test('is a capitalised genus and a lower-case epithet', () {
      final name = ScientificName.create('  Cardinalis   cardinalis ')
          .getOrElse((f) => fail('$f'));
      expect(name.value, 'Cardinalis cardinalis');
      expect(name.genus, 'Cardinalis');
      expect(name.epithet, 'cardinalis');
      expect(ScientificName.create('Grus grus').isRight(), isTrue);
      expect(ScientificName.create('Corvus corax-x').isRight(), isTrue);
    });

    test('rejects anything else', () {
      for (final bad in ['', 'cardinalis cardinalis', 'Cardinalis', 'A b c']) {
        expect(ScientificName.create(bad).isLeft(), isTrue, reason: bad);
      }
    });
  });

  test('FamilyName ends in -idae', () {
    expect(FamilyName.create(' Strigidae ').isRight(), isTrue);
    expect(FamilyName.create('Strigiformes').isLeft(), isTrue);
  });

  group('EnglishName and Credit', () {
    test('are trimmed, single-spaced and not empty', () {
      expect(
        EnglishName.create('  Great   Tit ').map((n) => n.value),
        right<Object, String>('Great Tit'),
      );
      expect(EnglishName.create('  ').isLeft(), isTrue);
      expect(
        Credit.create(' Sam  R. ').map((c) => c.value).toOption(),
        const Some('Sam R.'),
      );
      expect(Credit.create('').isLeft(), isTrue);
    });

    test('have a maximum length', () {
      expect(EnglishName.create('x' * EnglishName.maxLength).isRight(), isTrue);
      expect(
        EnglishName.create('x' * (EnglishName.maxLength + 1)).isLeft(),
        isTrue,
      );
      expect(Credit.create('x' * Credit.maxLength).isRight(), isTrue);
      expect(Credit.create('x' * (Credit.maxLength + 1)).isLeft(), isTrue);
    });
  });

  test('RecordingId is positive and written XC', () {
    expect(RecordingId.create(0).isLeft(), isTrue);
    expect(
      RecordingId.create(1234).map((id) => id.catalogue).toOption(),
      const Some('XC1234'),
    );
  });

  test('RecordingQuality reads A to E, anything else is unrated', () {
    expect(
      [
        'A',
        'b',
        ' C ',
        'D',
        'E',
        'no score',
        '',
      ].map(RecordingQuality.fromCode),
      [
        RecordingQuality.a,
        RecordingQuality.b,
        RecordingQuality.c,
        RecordingQuality.d,
        RecordingQuality.e,
        RecordingQuality.unrated,
        RecordingQuality.unrated,
      ],
    );
  });

  test('SoundLane: songs win over calls, the rest is other', () {
    expect(SoundLane.forTypes('song, call'), SoundLane.song);
    expect(SoundLane.forTypes('Dawn song'), SoundLane.song);
    expect(SoundLane.forTypes('alarm call'), SoundLane.call);
    expect(SoundLane.forTypes('drumming'), SoundLane.other);
    expect(SoundLane.forTypes(''), SoundLane.other);
  });

  group('Licence', () {
    test('reads iNaturalist codes', () {
      expect(
        [
          'cc0',
          'cc-by',
          'CC-BY-SA',
          'cc-by-nc',
          'cc-by-nc-sa',
          'cc-by-nd',
          'cc-by-nc-nd',
        ].map((code) => Licence.fromCode(code).map((l) => l.label)),
        [
          const Some('CC0'),
          const Some('CC BY'),
          const Some('CC BY-SA'),
          const Some('CC BY-NC'),
          const Some('CC BY-NC-SA'),
          const Some('CC BY-ND'),
          const Some('CC BY-NC-ND'),
        ],
      );
      expect(Licence.fromCode('all-rights-reserved'), const None());
    });

    test('reads licence addresses with their version', () {
      expect(
        Licence.fromUrl('//creativecommons.org/licenses/by-nc-sa/4.0/')
            .map((l) => l.label),
        const Some('CC BY-NC-SA 4.0'),
      );
      expect(
        Licence.fromUrl('https://creativecommons.org/publicdomain/zero/1.0/')
            .map((l) => l.label),
        const Some('CC0 1.0'),
      );
      expect(Licence.fromUrl('https://example.com/terms'), const None());
      expect(
        Licence.fromUrl('//creativecommons.org/licenses/by-xx/4.0/'),
        const None(),
      );
    });
  });

  group('SummaryText', () {
    test('is trimmed and not empty', () {
      expect(
        SummaryText.create('  A bird. ').map((t) => t.value),
        const Some('A bird.'),
      );
      expect(SummaryText.create('   '), const None());
    });

    test('a long text is cut after its last full sentence that fits', () {
      final sentence = '${'word ' * 20}end. ';
      final text = SummaryText.create(sentence * 40)
          .getOrElse(() => fail('not empty'));
      expect(text.value.length, lessThanOrEqualTo(SummaryText.maxLength));
      expect(text.value, endsWith('end.'));
    });

    test('a long text without sentences is cut with an ellipsis', () {
      final text = SummaryText.create('x' * 2000)
          .getOrElse(() => fail('not empty'));
      expect(text.value, endsWith('…'));
      expect(text.value.length, SummaryText.maxLength + 1);
    });
  });

  group('Catalog', () {
    test('finds families and birds by number', () {
      expect(sampleCatalog.family(owls.number), some(owls));
      expect(
        sampleCatalog.family(
          FamilyNumber.create(3).getOrElse((f) => fail('$f')),
        ),
        const None(),
      );
      expect(sampleCatalog.bird(northernCardinal.dex), some(northernCardinal));
      expect(
        sampleCatalog.bird(DexNumber.create(3).getOrElse((f) => fail('$f'))),
        const None(),
      );
    });

    test('lists a family, sorts by name and searches', () {
      expect(sampleCatalog.birdsOf(owls), [greatHornedOwl, tawnyOwl]);
      expect(sampleCatalog.alphabetical, [
        greatHornedOwl,
        northernCardinal,
        tawnyOwl,
      ]);
      expect(sampleCatalog.search(SearchText.of('owl')), [
        greatHornedOwl,
        tawnyOwl,
      ]);
      expect(sampleCatalog.search(SearchText.of('strix')), [tawnyOwl]);
      expect(sampleCatalog.search(SearchText.of('cardinalidae')), [
        northernCardinal,
      ]);
      expect(sampleCatalog.search(SearchText.of('')), hasLength(3));
      expect(sampleCatalog.search(SearchText.of('penguin')), isEmpty);
    });

    test('rejects lists that break its rules', () {
      expect(Catalog.create(families: [], species: []), const None());
      expect(Catalog.create(families: [owls], species: []), const None());
      expect(
        Catalog.create(families: [cardinals], species: [northernCardinal]),
        const None(),
        reason: 'families must be numbered from 1',
      );
      expect(
        Catalog.create(families: [owls], species: [tawnyOwl, greatHornedOwl]),
        const None(),
        reason: 'dex numbers go up',
      );
      expect(
        Catalog.create(families: [owls], species: [northernCardinal]),
        const None(),
        reason: 'every bird has a listed family',
      );
    });
  });
}
