// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Catalog {

 NonEmptyList<BirdFamily> get families; NonEmptyList<Species> get species;



@override
bool operator ==(Object other) {
  final _this = this as Catalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Catalog&&(identical(other.families, _this.families) || other.families == _this.families)&&(identical(other.species, _this.species) || other.species == _this.species));
}


@override
int get hashCode {
  final _this = this as Catalog;
  return Object.hash(runtimeType,_this.families,_this.species);
}

@override
String toString() {
  final _this = this as Catalog;
  return 'Catalog(families: ${_this.families}, species: ${_this.species})';
}


}





/// @nodoc


class _Catalog extends Catalog {
  const _Catalog({required this.families, required this.species}): super._();
  

@override final  NonEmptyList<BirdFamily> families;
@override final  NonEmptyList<Species> species;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Catalog&&(identical(other.families, families) || other.families == families)&&(identical(other.species, species) || other.species == species));
}


@override
int get hashCode {
    return Object.hash(runtimeType,families,species);
}

@override
String toString() {
    return 'Catalog._internal(families: $families, species: $species)';
}


}




// dart format on
