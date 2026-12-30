import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'xeno_canto_key.freezed.dart';

/// A xeno-canto API key: letters and digits only.
///
/// It is compiled into the app, so anyone with the app can dig it out; that
/// is fine while the app is for personal use. [toString] is redacted so the
/// key never ends up in logs or crash reports; read [value] only where it is
/// sent.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class XenoCantoKey with _$XenoCantoKey {
  const new _();

  const factory _internal(String value) = _XenoCantoKey;

  static final RegExp _pattern = RegExp(r'^[A-Za-z0-9]{8,128}$');

  /// Validates [input].
  static Either<ValueFailure<String>, XenoCantoKey> create(String input) =>
      _pattern.hasMatch(input)
      ? right(XenoCantoKey._internal(input))
      // The failed value is not echoed: it is a secret.
      : left(const ValueFailure.invalidFormat(failedValue: '<redacted>'));

  @override
  String toString() => 'XenoCantoKey(<redacted>)';
}
