import 'package:app_core/app_core.dart';
import 'package:chirpdex/config/xeno_canto_key.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  test('is 8 to 128 letters and digits', () {
    expect(XenoCantoKey.create('abcd1234').isRight(), isTrue);
    expect(XenoCantoKey.create('a' * 128).isRight(), isTrue);
    for (final bad in ['', 'short', 'a' * 129, 'with space 123', 'dash-1234']) {
      expect(XenoCantoKey.create(bad).isLeft(), isTrue, reason: bad);
    }
  });

  test('never shows the key, in its text or in a failure', () {
    final key = XenoCantoKey.create('secret1234').getOrElse((f) => fail('$f'));
    expect('$key', 'XenoCantoKey(<redacted>)');
    expect(key.value, 'secret1234');
    expect(
      XenoCantoKey.create('secret!'),
      left<ValueFailure<String>, XenoCantoKey>(
        const ValueFailure.invalidFormat(failedValue: '<redacted>'),
      ),
    );
  });
}
