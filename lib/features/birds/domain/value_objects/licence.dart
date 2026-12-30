import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'licence.freezed.dart';

/// The Creative Commons licences media can come with. Chirpdex shows media
/// only when it has one of these; "all rights reserved" media is left out.
enum LicenceKind {
  /// CC0: no rights reserved.
  cc0,

  /// CC BY.
  by,

  /// CC BY-SA.
  bySa,

  /// CC BY-NC.
  byNc,

  /// CC BY-NC-SA.
  byNcSa,

  /// CC BY-ND.
  byNd,

  /// CC BY-NC-ND.
  byNcNd;

  /// The kind for a code such as `by-nc-sa` or `cc-by-nc` (case and a `cc-`
  /// prefix do not matter).
  static Option<LicenceKind> fromCode(String code) =>
      switch (code.toLowerCase().replaceFirst(RegExp('^cc-'), '')) {
        'cc0' || 'zero' => const Some(cc0),
        'by' => const Some(by),
        'by-sa' => const Some(bySa),
        'by-nc' => const Some(byNc),
        'by-nc-sa' => const Some(byNcSa),
        'by-nd' => const Some(byNd),
        'by-nc-nd' => const Some(byNcNd),
        _ => const None(),
      };

  /// How the licence is written in a credit line, such as `CC BY-NC-SA`.
  String get label => switch (this) {
    cc0 => 'CC0',
    by => 'CC BY',
    bySa => 'CC BY-SA',
    byNc => 'CC BY-NC',
    byNcSa => 'CC BY-NC-SA',
    byNd => 'CC BY-ND',
    byNcNd => 'CC BY-NC-ND',
  };
}

/// A Creative Commons licence, with its version when the source gives one.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class Licence with _$Licence {
  const new _();

  const factory _internal({
    required LicenceKind kind,
    required Option<String> version,
  }) = _Licence;

  static final RegExp _url = RegExp(
    r'creativecommons\.org/(?:licenses|publicdomain)/([a-z-]+|zero)/(\d+\.\d+)',
  );

  /// From an iNaturalist code such as `cc-by-nc`.
  static Option<Licence> fromCode(String code) =>
      LicenceKind.fromCode(code)
          .map((kind) => Licence._internal(kind: kind, version: const None()));

  /// From a licence address such as
  /// `//creativecommons.org/licenses/by-nc-sa/4.0/` (xeno-canto).
  static Option<Licence> fromUrl(String url) =>
      Option.fromNullable(_url.firstMatch(url)).flatMap(
        (match) => LicenceKind.fromCode(match[1] ?? '').map(
          (kind) => Licence._internal(
            kind: kind,
            version: Option.fromNullable(match[2]),
          ),
        ),
      );

  /// How the licence is written in a credit line, such as `CC BY-NC-SA 4.0`.
  String get label =>
      version.match(() => kind.label, (version) => '${kind.label} $version');
}
