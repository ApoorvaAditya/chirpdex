// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bird_family.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BirdFamily {

 FamilyNumber get number; FamilyName get scientific; EnglishName get english;
/// Create a copy of BirdFamily
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdFamilyCopyWith<BirdFamily> get copyWith => _$BirdFamilyCopyWithImpl<BirdFamily>(this as BirdFamily, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BirdFamily;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdFamily&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.scientific, _this.scientific) || other.scientific == _this.scientific)&&(identical(other.english, _this.english) || other.english == _this.english));
}


@override
int get hashCode {
  final _this = this as BirdFamily;
  return Object.hash(runtimeType,_this.number,_this.scientific,_this.english);
}

@override
String toString() {
  final _this = this as BirdFamily;
  return 'BirdFamily(number: ${_this.number}, scientific: ${_this.scientific}, english: ${_this.english})';
}


}

/// @nodoc
abstract mixin class $BirdFamilyCopyWith<$Res>  {
  factory $BirdFamilyCopyWith(BirdFamily value, $Res Function(BirdFamily) _then) = _$BirdFamilyCopyWithImpl;
@useResult
$Res call({
 FamilyNumber number, FamilyName scientific, EnglishName english
});




}
/// @nodoc
class _$BirdFamilyCopyWithImpl<$Res>
    implements $BirdFamilyCopyWith<$Res> {
  _$BirdFamilyCopyWithImpl(this._self, this._then);

  final BirdFamily _self;
  final $Res Function(BirdFamily) _then;

/// Create a copy of BirdFamily
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? number = null,Object? scientific = null,Object? english = null,}) {
  return _then(BirdFamily(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as FamilyNumber,scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as FamilyName,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as EnglishName,
  ));
}

}


/// Adds pattern-matching-related methods to [BirdFamily].
extension BirdFamilyPatterns on BirdFamily {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BirdFamily value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BirdFamily() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BirdFamily value)  $default,){
final _that = this;
switch (_that) {
case _BirdFamily():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BirdFamily value)?  $default,){
final _that = this;
switch (_that) {
case _BirdFamily() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FamilyNumber number,  FamilyName scientific,  EnglishName english)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BirdFamily() when $default != null:
return $default(_that.number,_that.scientific,_that.english);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FamilyNumber number,  FamilyName scientific,  EnglishName english)  $default,) {final _that = this;
switch (_that) {
case _BirdFamily():
return $default(_that.number,_that.scientific,_that.english);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FamilyNumber number,  FamilyName scientific,  EnglishName english)?  $default,) {final _that = this;
switch (_that) {
case _BirdFamily() when $default != null:
return $default(_that.number,_that.scientific,_that.english);case _:
  return null;

}
}

}

/// @nodoc


class _BirdFamily extends BirdFamily {
  const _BirdFamily({required this.number, required this.scientific, required this.english}): super._();
  

@override final  FamilyNumber number;
@override final  FamilyName scientific;
@override final  EnglishName english;

/// Create a copy of BirdFamily
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BirdFamilyCopyWith<_BirdFamily> get copyWith => __$BirdFamilyCopyWithImpl<_BirdFamily>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BirdFamily&&(identical(other.number, number) || other.number == number)&&(identical(other.scientific, scientific) || other.scientific == scientific)&&(identical(other.english, english) || other.english == english));
}


@override
int get hashCode {
    return Object.hash(runtimeType,number,scientific,english);
}

@override
String toString() {
    return 'BirdFamily(number: $number, scientific: $scientific, english: $english)';
}


}

/// @nodoc
abstract mixin class _$BirdFamilyCopyWith<$Res> implements $BirdFamilyCopyWith<$Res> {
  factory _$BirdFamilyCopyWith(_BirdFamily value, $Res Function(_BirdFamily) _then) = __$BirdFamilyCopyWithImpl;
@override @useResult
$Res call({
 FamilyNumber number, FamilyName scientific, EnglishName english
});




}
/// @nodoc
class __$BirdFamilyCopyWithImpl<$Res>
    implements _$BirdFamilyCopyWith<$Res> {
  __$BirdFamilyCopyWithImpl(this._self, this._then);

  final _BirdFamily _self;
  final $Res Function(_BirdFamily) _then;

/// Create a copy of BirdFamily
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? number = null,Object? scientific = null,Object? english = null,}) {
  return _then(_BirdFamily(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as FamilyNumber,scientific: null == scientific ? _self.scientific : scientific // ignore: cast_nullable_to_non_nullable
as FamilyName,english: null == english ? _self.english : english // ignore: cast_nullable_to_non_nullable
as EnglishName,
  ));
}


}

// dart format on
