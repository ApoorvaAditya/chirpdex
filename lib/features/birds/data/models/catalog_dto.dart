import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_dto.freezed.dart';
part 'catalog_dto.g.dart';

/// A family as `assets/taxonomy/birds.json` lists it. Raw and unvalidated.
@freezed
abstract class FamilyDto with _$FamilyDto {
  /// Creates a DTO from raw fields.
  const factory({required String scientific, required String english}) =
      _FamilyDto;

  /// Decodes a DTO. Throws on a missing field or a wrong type; callers run it
  /// inside `Option.tryCatch`.
  factory fromJson(Map<String, dynamic> json) => _$FamilyDtoFromJson(json);
}

/// A species as `assets/taxonomy/birds.json` lists it. Raw and unvalidated.
/// [family] is the family's number: its place in the file's family list,
/// counting from 1.
@freezed
abstract class SpeciesDto with _$SpeciesDto {
  /// Creates a DTO from raw fields.
  const factory({
    required int family,
    required String scientific,
    required String english,
  }) = _SpeciesDto;

  /// Decodes a DTO. Throws on a missing field or a wrong type; callers run it
  /// inside `Option.tryCatch`.
  factory fromJson(Map<String, dynamic> json) => _$SpeciesDtoFromJson(json);
}
