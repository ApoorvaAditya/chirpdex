// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FamilyDto _$FamilyDtoFromJson(Map<String, dynamic> json) => _FamilyDto(
  scientific: json['scientific'] as String,
  english: json['english'] as String,
);

Map<String, dynamic> _$FamilyDtoToJson(_FamilyDto instance) =>
    <String, dynamic>{
      'scientific': instance.scientific,
      'english': instance.english,
    };

_SpeciesDto _$SpeciesDtoFromJson(Map<String, dynamic> json) => _SpeciesDto(
  family: (json['family'] as num).toInt(),
  scientific: json['scientific'] as String,
  english: json['english'] as String,
);

Map<String, dynamic> _$SpeciesDtoToJson(_SpeciesDto instance) =>
    <String, dynamic>{
      'family': instance.family,
      'scientific': instance.scientific,
      'english': instance.english,
    };
