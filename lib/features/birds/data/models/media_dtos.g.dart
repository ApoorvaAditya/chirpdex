// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_dtos.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_XcRecordingDto _$XcRecordingDtoFromJson(Map<String, dynamic> json) =>
    _XcRecordingDto(
      id: json['id'] as String,
      file: json['file'] as String,
      sono: XcSonogramDto.fromJson(json['sono'] as Map<String, dynamic>),
      lic: json['lic'] as String,
      type: json['type'] as String? ?? '',
      q: json['q'] as String? ?? '',
      length: json['length'] as String? ?? '',
      rec: json['rec'] as String? ?? '',
      loc: json['loc'] as String? ?? '',
      cnt: json['cnt'] as String? ?? '',
    );

Map<String, dynamic> _$XcRecordingDtoToJson(_XcRecordingDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'file': instance.file,
      'sono': instance.sono,
      'lic': instance.lic,
      'type': instance.type,
      'q': instance.q,
      'length': instance.length,
      'rec': instance.rec,
      'loc': instance.loc,
      'cnt': instance.cnt,
    };

_XcSonogramDto _$XcSonogramDtoFromJson(Map<String, dynamic> json) =>
    _XcSonogramDto(
      med: json['med'] as String,
      large: json['large'] as String? ?? '',
    );

Map<String, dynamic> _$XcSonogramDtoToJson(_XcSonogramDto instance) =>
    <String, dynamic>{'med': instance.med, 'large': instance.large};

_TaxonDto _$TaxonDtoFromJson(Map<String, dynamic> json) => _TaxonDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  defaultPhoto: json['default_photo'] == null
      ? null
      : InatPhotoDto.fromJson(json['default_photo'] as Map<String, dynamic>),
  taxonPhotos:
      (json['taxon_photos'] as List<dynamic>?)
          ?.map((e) => TaxonPhotoDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TaxonPhotoDto>[],
);

Map<String, dynamic> _$TaxonDtoToJson(_TaxonDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'default_photo': instance.defaultPhoto,
  'taxon_photos': instance.taxonPhotos,
};

_TaxonPhotoDto _$TaxonPhotoDtoFromJson(Map<String, dynamic> json) =>
    _TaxonPhotoDto(
      photo: InatPhotoDto.fromJson(json['photo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TaxonPhotoDtoToJson(_TaxonPhotoDto instance) =>
    <String, dynamic>{'photo': instance.photo};

_InatPhotoDto _$InatPhotoDtoFromJson(Map<String, dynamic> json) =>
    _InatPhotoDto(
      mediumUrl: json['medium_url'] as String?,
      licenseCode: json['license_code'] as String?,
      attribution: json['attribution'] as String? ?? '',
    );

Map<String, dynamic> _$InatPhotoDtoToJson(_InatPhotoDto instance) =>
    <String, dynamic>{
      'medium_url': instance.mediumUrl,
      'license_code': instance.licenseCode,
      'attribution': instance.attribution,
    };

_WikiSummaryDto _$WikiSummaryDtoFromJson(Map<String, dynamic> json) =>
    _WikiSummaryDto(
      type: json['type'] as String? ?? '',
      extract: json['extract'] as String? ?? '',
      urls: json['content_urls'] == null
          ? null
          : WikiUrlsDto.fromJson(json['content_urls'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WikiSummaryDtoToJson(_WikiSummaryDto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'extract': instance.extract,
      'content_urls': instance.urls,
    };

_WikiUrlsDto _$WikiUrlsDtoFromJson(Map<String, dynamic> json) => _WikiUrlsDto(
  desktop: WikiUrlDto.fromJson(json['desktop'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WikiUrlsDtoToJson(_WikiUrlsDto instance) =>
    <String, dynamic>{'desktop': instance.desktop};

_WikiUrlDto _$WikiUrlDtoFromJson(Map<String, dynamic> json) =>
    _WikiUrlDto(page: json['page'] as String);

Map<String, dynamic> _$WikiUrlDtoToJson(_WikiUrlDto instance) =>
    <String, dynamic>{'page': instance.page};
