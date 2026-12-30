// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'licence.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Licence {

 LicenceKind get kind; Option<String> get version;



@override
bool operator ==(Object other) {
  final _this = this as Licence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Licence&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as Licence;
  return Object.hash(runtimeType,_this.kind,_this.version);
}

@override
String toString() {
  final _this = this as Licence;
  return 'Licence(kind: ${_this.kind}, version: ${_this.version})';
}


}





/// @nodoc


class _Licence extends Licence {
  const _Licence({required this.kind, required this.version}): super._();
  

@override final  LicenceKind kind;
@override final  Option<String> version;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Licence&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,version);
}

@override
String toString() {
    return 'Licence._internal(kind: $kind, version: $version)';
}


}




// dart format on
