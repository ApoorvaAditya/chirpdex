import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_dtos.freezed.dart';
part 'media_dtos.g.dart';

/// One recording as xeno-canto's API sends it. Raw and unvalidated; most
/// fields are strings, numbers included.
@freezed
abstract class XcRecordingDto with _$XcRecordingDto {
  /// Creates a DTO from raw fields.
  const factory({
    required String id,
    required String file,
    required XcSonogramDto sono,
    required String lic,
    @Default('') String type,
    @Default('') String q,
    @Default('') String length,
    @Default('') String rec,
    @Default('') String loc,
    @Default('') String cnt,
  }) = _XcRecordingDto;

  /// Decodes a DTO. Throws on a missing field or a wrong type; callers run
  /// it inside `Option.tryCatch`.
  factory fromJson(Map<String, dynamic> json) => _$XcRecordingDtoFromJson(json);
}

/// The sonogram pictures of a recording, by size.
@freezed
abstract class XcSonogramDto with _$XcSonogramDto {
  /// Creates a DTO from raw fields.
  const factory({required String med, @Default('') String large}) =
      _XcSonogramDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$XcSonogramDtoFromJson(json);
}

/// A taxon as iNaturalist's API sends it, with the photos it was asked for.
@freezed
abstract class TaxonDto with _$TaxonDto {
  /// Creates a DTO from raw fields.
  const factory({
    required int id,
    required String name,
    @JsonKey(name: 'default_photo') InatPhotoDto? defaultPhoto,
    @JsonKey(name: 'taxon_photos')
    @Default(<TaxonPhotoDto>[])
    List<TaxonPhotoDto> taxonPhotos,
  }) = _TaxonDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$TaxonDtoFromJson(json);
}

/// One entry of a taxon's photo list.
@freezed
abstract class TaxonPhotoDto with _$TaxonPhotoDto {
  /// Creates a DTO from raw fields.
  const factory({required InatPhotoDto photo}) = _TaxonPhotoDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$TaxonPhotoDtoFromJson(json);
}

/// A photo as iNaturalist's API sends it. [licenseCode] is null for "all
/// rights reserved".
@freezed
abstract class InatPhotoDto with _$InatPhotoDto {
  /// Creates a DTO from raw fields.
  const factory({
    @JsonKey(name: 'medium_url') String? mediumUrl,
    @JsonKey(name: 'license_code') String? licenseCode,
    @Default('') String attribution,
  }) = _InatPhotoDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$InatPhotoDtoFromJson(json);
}

/// An article summary as Wikipedia's REST API sends it.
@freezed
abstract class WikiSummaryDto with _$WikiSummaryDto {
  /// Creates a DTO from raw fields.
  const factory({
    @Default('') String type,
    @Default('') String extract,
    @JsonKey(name: 'content_urls') WikiUrlsDto? urls,
  }) = _WikiSummaryDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$WikiSummaryDtoFromJson(json);
}

/// The addresses of an article.
@freezed
abstract class WikiUrlsDto with _$WikiUrlsDto {
  /// Creates a DTO from raw fields.
  const factory({required WikiUrlDto desktop}) = _WikiUrlsDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$WikiUrlsDtoFromJson(json);
}

/// One address of an article.
@freezed
abstract class WikiUrlDto with _$WikiUrlDto {
  /// Creates a DTO from raw fields.
  const factory({required String page}) = _WikiUrlDto;

  /// Decodes a DTO.
  factory fromJson(Map<String, dynamic> json) => _$WikiUrlDtoFromJson(json);
}
