// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FamilyDto {

 String get scientific; String get english;
/// Create a copy of FamilyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FamilyDtoCopyWith<FamilyDto> get copyWith => _$FamilyDtoCopyWithImpl<FamilyDto>(this as FamilyDto, _$identity);

  /// Serializes this FamilyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FamilyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FamilyDto&&(identical(other.scientific, _this.scientific) || other.scientific == _this.scientific)&&(identical(other.english, _this.english) || other.english == _this.english));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FamilyDto;
  return Object.hash(runtimeType,_this.scientific,_this.english);
}

@override
String toString() {
  final _this = this as FamilyDto;
  return 'FamilyDto(scientific: ${_this.scientific}, english: ${_this.english})';
}


}

/// @nodoc
abstract mixin class $FamilyDtoCopyWith<$Res>  {
  factory $FamilyDtoCopyWith(FamilyDto value, $Res Function(FamilyDto) _then) = _$FamilyDtoCopyWithImpl;
@useResult
$Res call({
 String scientific, String english
});




}
/// @nodoc
class _$FamilyDtoCopyWithImpl<$Res>
    implements $FamilyDtoCopyWith<$Res> {
  _$FamilyDtoCopyWithImpl(this._self, this._then);

  final FamilyDto _self;
  final $Res Function(FamilyDto) _then;

/// Create a copy of FamilyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scientific = null,Object? english = null,}) {
  return _then(FamilyDto(
scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FamilyDto].
extension FamilyDtoPatterns on FamilyDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FamilyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FamilyDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FamilyDto value)  $default,){
final _that = this;
switch (_that) {
case _FamilyDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FamilyDto value)?  $default,){
final _that = this;
switch (_that) {
case _FamilyDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String scientific,  String english)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FamilyDto() when $default != null:
return $default(_that.scientific,_that.english);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String scientific,  String english)  $default,) {final _that = this;
switch (_that) {
case _FamilyDto():
return $default(_that.scientific,_that.english);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String scientific,  String english)?  $default,) {final _that = this;
switch (_that) {
case _FamilyDto() when $default != null:
return $default(_that.scientific,_that.english);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FamilyDto implements FamilyDto {
  const _FamilyDto({required this.scientific, required this.english});
  factory _FamilyDto.fromJson(Map<String, dynamic> json) => _$FamilyDtoFromJson(json);

@override final  String scientific;
@override final  String english;

/// Create a copy of FamilyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FamilyDtoCopyWith<_FamilyDto> get copyWith => __$FamilyDtoCopyWithImpl<_FamilyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FamilyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FamilyDto&&(identical(other.scientific, scientific) || other.scientific == scientific)&&(identical(other.english, english) || other.english == english));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,scientific,english);
}

@override
String toString() {
    return 'FamilyDto(scientific: $scientific, english: $english)';
}


}

/// @nodoc
abstract mixin class _$FamilyDtoCopyWith<$Res> implements $FamilyDtoCopyWith<$Res> {
  factory _$FamilyDtoCopyWith(_FamilyDto value, $Res Function(_FamilyDto) _then) = __$FamilyDtoCopyWithImpl;
@override @useResult
$Res call({
 String scientific, String english
});




}
/// @nodoc
class __$FamilyDtoCopyWithImpl<$Res>
    implements _$FamilyDtoCopyWith<$Res> {
  __$FamilyDtoCopyWithImpl(this._self, this._then);

  final _FamilyDto _self;
  final $Res Function(_FamilyDto) _then;

/// Create a copy of FamilyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scientific = null,Object? english = null,}) {
  return _then(_FamilyDto(
scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SpeciesDto {

 int get family; String get scientific; String get english;
/// Create a copy of SpeciesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeciesDtoCopyWith<SpeciesDto> get copyWith => _$SpeciesDtoCopyWithImpl<SpeciesDto>(this as SpeciesDto, _$identity);

  /// Serializes this SpeciesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SpeciesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeciesDto&&(identical(other.family, _this.family) || other.family == _this.family)&&(identical(other.scientific, _this.scientific) || other.scientific == _this.scientific)&&(identical(other.english, _this.english) || other.english == _this.english));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SpeciesDto;
  return Object.hash(runtimeType,_this.family,_this.scientific,_this.english);
}

@override
String toString() {
  final _this = this as SpeciesDto;
  return 'SpeciesDto(family: ${_this.family}, scientific: ${_this.scientific}, english: ${_this.english})';
}


}

/// @nodoc
abstract mixin class $SpeciesDtoCopyWith<$Res>  {
  factory $SpeciesDtoCopyWith(SpeciesDto value, $Res Function(SpeciesDto) _then) = _$SpeciesDtoCopyWithImpl;
@useResult
$Res call({
 int family, String scientific, String english
});




}
/// @nodoc
class _$SpeciesDtoCopyWithImpl<$Res>
    implements $SpeciesDtoCopyWith<$Res> {
  _$SpeciesDtoCopyWithImpl(this._self, this._then);

  final SpeciesDto _self;
  final $Res Function(SpeciesDto) _then;

/// Create a copy of SpeciesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? family = null,Object? scientific = null,Object? english = null,}) {
  return _then(SpeciesDto(
family: null == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as int,scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeciesDto].
extension SpeciesDtoPatterns on SpeciesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeciesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeciesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeciesDto value)  $default,){
final _that = this;
switch (_that) {
case _SpeciesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeciesDto value)?  $default,){
final _that = this;
switch (_that) {
case _SpeciesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int family,  String scientific,  String english)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeciesDto() when $default != null:
return $default(_that.family,_that.scientific,_that.english);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int family,  String scientific,  String english)  $default,) {final _that = this;
switch (_that) {
case _SpeciesDto():
return $default(_that.family,_that.scientific,_that.english);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int family,  String scientific,  String english)?  $default,) {final _that = this;
switch (_that) {
case _SpeciesDto() when $default != null:
return $default(_that.family,_that.scientific,_that.english);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpeciesDto implements SpeciesDto {
  const _SpeciesDto({required this.family, required this.scientific, required this.english});
  factory _SpeciesDto.fromJson(Map<String, dynamic> json) => _$SpeciesDtoFromJson(json);

@override final  int family;
@override final  String scientific;
@override final  String english;

/// Create a copy of SpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeciesDtoCopyWith<_SpeciesDto> get copyWith => __$SpeciesDtoCopyWithImpl<_SpeciesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpeciesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeciesDto&&(identical(other.family, family) || other.family == family)&&(identical(other.scientific, scientific) || other.scientific == scientific)&&(identical(other.english, english) || other.english == english));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,family,scientific,english);
}

@override
String toString() {
    return 'SpeciesDto(family: $family, scientific: $scientific, english: $english)';
}


}

/// @nodoc
abstract mixin class _$SpeciesDtoCopyWith<$Res> implements $SpeciesDtoCopyWith<$Res> {
  factory _$SpeciesDtoCopyWith(_SpeciesDto value, $Res Function(_SpeciesDto) _then) = __$SpeciesDtoCopyWithImpl;
@override @useResult
$Res call({
 int family, String scientific, String english
});




}
/// @nodoc
class __$SpeciesDtoCopyWithImpl<$Res>
    implements _$SpeciesDtoCopyWith<$Res> {
  __$SpeciesDtoCopyWithImpl(this._self, this._then);

  final _SpeciesDto _self;
  final $Res Function(_SpeciesDto) _then;

/// Create a copy of SpeciesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? family = null,Object? scientific = null,Object? english = null,}) {
  return _then(_SpeciesDto(
family: null == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as int,scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as String,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
