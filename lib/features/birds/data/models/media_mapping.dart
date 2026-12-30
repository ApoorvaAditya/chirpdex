import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/data/models/media_dtos.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/value_objects/credit.dart';
import 'package:chirpdex/features/birds/domain/value_objects/licence.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_id.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:fpdart/fpdart.dart';

/// Turns the raw answers of the public APIs into domain values. Each
/// function returns `None` for an entry that breaks a rule, so one bad
/// entry never spoils the rest.
abstract final class MediaMapping {
  /// An address that may be protocol-relative (`//xeno-canto.org/...`, as
  /// xeno-canto writes them); such addresses get `https:`.
  static Option<HttpUrl> url(String raw) =>
      HttpUrl.create(raw.startsWith('//') ? 'https:$raw' : raw).toOption();

  /// A length written `m:ss` or `h:mm:ss`.
  static Option<Duration> length(String raw) {
    final parts = raw.trim().split(':');
    final numbers = parts.map(int.tryParse).toList();
    if (parts.length < 2 || parts.length > 3 || numbers.contains(null)) {
      return const None();
    }
    final values = [for (final n in numbers) n ?? 0];
    final seconds = values.fold(0, (total, n) => total * 60 + n);
    return Some(Duration(seconds: seconds));
  }

  /// A recording, or `None` when its id, audio, sonogram, recordist or
  /// licence is missing or unusable.
  static Option<Recording> recording(XcRecordingDto dto) {
    final place = [dto.loc, dto.cnt].where((s) => s.trim().isNotEmpty);
    return Option.fromNullable(int.tryParse(dto.id))
        .flatMap((id) => RecordingId.create(id).toOption())
        .flatMap(
          (id) => url(dto.file).flatMap(
            (audio) =>
                url(dto.sono.large.isEmpty ? dto.sono.med : dto.sono.large)
                    .flatMap(
                      (sonogram) => Credit.create(dto.rec).toOption().flatMap(
                        (recordist) => Licence.fromUrl(dto.lic).map(
                          (licence) => Recording(
                            id: id,
                            lane: SoundLane.forTypes(dto.type),
                            kinds: Credit.create(dto.type).toOption(),
                            quality: RecordingQuality.fromCode(dto.q),
                            length: length(dto.length)
                                .getOrElse(() => Duration.zero),
                            audio: audio,
                            sonogram: sonogram,
                            recordist: recordist,
                            licence: licence,
                            place: Credit.create(place.join(', ')).toOption(),
                          ),
                        ),
                      ),
                    ),
          ),
        );
  }

  /// A photo, or `None` when it has no address, credit or Creative Commons
  /// licence.
  static Option<BirdPhoto> photo(InatPhotoDto dto) =>
      Option.fromNullable(dto.mediumUrl)
          .flatMap(url)
          .flatMap(
            (address) => Option.fromNullable(dto.licenseCode)
                .flatMap(Licence.fromCode)
                .flatMap(
                  (licence) => Credit.create(dto.attribution).toOption().map(
                    (credit) => BirdPhoto(
                      url: address,
                      credit: credit,
                      licence: licence,
                    ),
                  ),
                ),
          );

  /// A summary, or `None` for a disambiguation page or one without text.
  static Option<BirdSummary> summary(WikiSummaryDto dto) =>
      Option.fromPredicate(dto.type, (type) => type == 'standard')
          .flatMap((_) => SummaryText.create(dto.extract))
          .flatMap(
            (text) => Option.fromNullable(dto.urls)
                .flatMap((urls) => url(urls.desktop.page))
                .map((article) => BirdSummary(text: text, article: article)),
          );

  /// The value of [key] in [json] when [json] is a JSON object.
  static Object? field(Object? json, String key) => switch (json) {
    final Map<String, dynamic> object => object[key],
    _ => null,
  };

  /// The entries of [list] that decode with [fromJson] and map with
  /// [toDomain]; the rest are left out.
  static List<T> each<D, T>(
    Object? list,
    D Function(Map<String, dynamic>) fromJson,
    Option<T> Function(D) toDomain,
  ) => [
    if (list case final List<dynamic> items)
      for (final item in items)
        if (item case final Map<String, dynamic> json)
          if (Option.tryCatch(() => fromJson(json)).flatMap<T>(toDomain)
              case Some(:final value))
            value,
  ];
}
