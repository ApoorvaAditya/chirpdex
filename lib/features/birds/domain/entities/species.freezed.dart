// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'species.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Species {

 DexNumber get dex; ScientificName get scientific; EnglishName get english; BirdFamily get family;
/// Create a copy of Species
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeciesCopyWith<Species> get copyWith => _$SpeciesCopyWithImpl<Species>(this as Species, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Species;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Species&&(identical(other.dex, _this.dex) || other.dex == _this.dex)&&(identical(other.scientific, _this.scientific) || other.scientific == _this.scientific)&&(identical(other.english, _this.english) || other.english == _this.english)&&(identical(other.family, _this.family) || other.family == _this.family));
}


@override
int get hashCode {
  final _this = this as Species;
  return Object.hash(runtimeType,_this.dex,_this.scientific,_this.english,_this.family);
}

@override
String toString() {
  final _this = this as Species;
  return 'Species(dex: ${_this.dex}, scientific: ${_this.scientific}, english: ${_this.english}, family: ${_this.family})';
}


}

/// @nodoc
abstract mixin class $SpeciesCopyWith<$Res>  {
  factory $SpeciesCopyWith(Species value, $Res Function(Species) _then) = _$SpeciesCopyWithImpl;
@useResult
$Res call({
 DexNumber dex, ScientificName scientific, EnglishName english, BirdFamily family
});


$BirdFamilyCopyWith<$Res> get family;

}
/// @nodoc
class _$SpeciesCopyWithImpl<$Res>
    implements $SpeciesCopyWith<$Res> {
  _$SpeciesCopyWithImpl(this._self, this._then);

  final Species _self;
  final $Res Function(Species) _then;

/// Create a copy of Species
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dex = null,Object? scientific = null,Object? english = null,Object? family = null,}) {
  return _then(Species(
dex: null == dex ? _self.dex : dex // ignore: cast_nullable_to_non_nullable
as DexNumber,scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as ScientificName,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as EnglishName,family: null == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as BirdFamily,
  ));
}
/// Create a copy of Species
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BirdFamilyCopyWith<$Res> get family {
  
  return $BirdFamilyCopyWith<$Res>(_self.family, (value) {
    return _then(_self.copyWith(family: value));
  });
}
}


/// Adds pattern-matching-related methods to [Species].
extension SpeciesPatterns on Species {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Species value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Species() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Species value)  $default,){
final _that = this;
switch (_that) {
case _Species():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Species value)?  $default,){
final _that = this;
switch (_that) {
case _Species() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DexNumber dex,  ScientificName scientific,  EnglishName english,  BirdFamily family)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Species() when $default != null:
return $default(_that.dex,_that.scientific,_that.english,_that.family);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DexNumber dex,  ScientificName scientific,  EnglishName english,  BirdFamily family)  $default,) {final _that = this;
switch (_that) {
case _Species():
return $default(_that.dex,_that.scientific,_that.english,_that.family);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DexNumber dex,  ScientificName scientific,  EnglishName english,  BirdFamily family)?  $default,) {final _that = this;
switch (_that) {
case _Species() when $default != null:
return $default(_that.dex,_that.scientific,_that.english,_that.family);case _:
  return null;

}
}

}

/// @nodoc


class _Species extends Species {
  const _Species({required this.dex, required this.scientific, required this.english, required this.family}): super._();
  

@override final  DexNumber dex;
@override final  ScientificName scientific;
@override final  EnglishName english;
@override final  BirdFamily family;

/// Create a copy of Species
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeciesCopyWith<_Species> get copyWith => __$SpeciesCopyWithImpl<_Species>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Species&&(identical(other.dex, dex) || other.dex == dex)&&(identical(other.scientific, scientific) || other.scientific == scientific)&&(identical(other.english, english) || other.english == english)&&(identical(other.family, family) || other.family == family));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dex,scientific,english,family);
}

@override
String toString() {
    return 'Species(dex: $dex, scientific: $scientific, english: $english, family: $family)';
}


}

/// @nodoc
abstract mixin class _$SpeciesCopyWith<$Res> implements $SpeciesCopyWith<$Res> {
  factory _$SpeciesCopyWith(_Species value, $Res Function(_Species) _then) = __$SpeciesCopyWithImpl;
@override @useResult
$Res call({
 DexNumber dex, ScientificName scientific, EnglishName english, BirdFamily family
});


@override $BirdFamilyCopyWith<$Res> get family;

}
/// @nodoc
class __$SpeciesCopyWithImpl<$Res>
    implements _$SpeciesCopyWith<$Res> {
  __$SpeciesCopyWithImpl(this._self, this._then);

  final _Species _self;
  final $Res Function(_Species) _then;

/// Create a copy of Species
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dex = null,Object? scientific = null,Object? english = null,Object? family = null,}) {
  return _then(_Species(
dex: null == dex ? _self.dex : dex // ignore: cast_nullable_to_non_nullable
as DexNumber,scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as ScientificName,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as EnglishName,family: null == family ? _self.family : family // ignore: cast_nullable_to_non_nullable
as BirdFamily,
  ));
}

/// Create a copy of Species
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BirdFamilyCopyWith<$Res> get family {
  
  return $BirdFamilyCopyWith<$Res>(_self.family, (value) {
    return _then(_self.copyWith(family: value));
  });
}
}

// dart format on
