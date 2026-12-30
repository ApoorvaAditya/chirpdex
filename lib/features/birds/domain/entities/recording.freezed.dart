// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recording.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Recording {

 RecordingId get id; SoundLane get lane;/// The kinds of sound as the recordist tagged them, such as
/// `alarm call`.
 Option<Credit> get kinds; RecordingQuality get quality; Duration get length; HttpUrl get audio; HttpUrl get sonogram; Credit get recordist; Licence get licence;/// Where it was recorded, such as `Indiana, United States`.
 Option<Credit> get place;
/// Create a copy of Recording
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordingCopyWith<Recording> get copyWith => _$RecordingCopyWithImpl<Recording>(this as Recording, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Recording;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recording&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.lane, _this.lane) || other.lane == _this.lane)&&(identical(other.kinds, _this.kinds) || other.kinds == _this.kinds)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.audio, _this.audio) || other.audio == _this.audio)&&(identical(other.sonogram, _this.sonogram) || other.sonogram == _this.sonogram)&&(identical(other.recordist, _this.recordist) || other.recordist == _this.recordist)&&(identical(other.licence, _this.licence) || other.licence == _this.licence)&&(identical(other.place, _this.place) || other.place == _this.place));
}


@override
int get hashCode {
  final _this = this as Recording;
  return Object.hash(runtimeType,_this.id,_this.lane,_this.kinds,_this.quality,_this.length,_this.audio,_this.sonogram,_this.recordist,_this.licence,_this.place);
}

@override
String toString() {
  final _this = this as Recording;
  return 'Recording(id: ${_this.id}, lane: ${_this.lane}, kinds: ${_this.kinds}, quality: ${_this.quality}, length: ${_this.length}, audio: ${_this.audio}, sonogram: ${_this.sonogram}, recordist: ${_this.recordist}, licence: ${_this.licence}, place: ${_this.place})';
}


}

/// @nodoc
abstract mixin class $RecordingCopyWith<$Res>  {
  factory $RecordingCopyWith(Recording value, $Res Function(Recording) _then) = _$RecordingCopyWithImpl;
@useResult
$Res call({
 RecordingId id, SoundLane lane, Option<Credit> kinds, RecordingQuality quality, Duration length, HttpUrl audio, HttpUrl sonogram, Credit recordist, Licence licence, Option<Credit> place
});




}
/// @nodoc
class _$RecordingCopyWithImpl<$Res>
    implements $RecordingCopyWith<$Res> {
  _$RecordingCopyWithImpl(this._self, this._then);

  final Recording _self;
  final $Res Function(Recording) _then;

/// Create a copy of Recording
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lane = null,Object? kinds = null,Object? quality = null,Object? length = null,Object? audio = null,Object? sonogram = null,Object? recordist = null,Object? licence = null,Object? place = null,}) {
  return _then(Recording(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as RecordingId,lane: null == lane ? _self.lane : lane // ignore: cast_nullable_to_non_nullable
as SoundLane,kinds: null == kinds ? _self.kinds : kinds // ignore: cast_nullable_to_non_nullable
as Option<Credit>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as RecordingQuality,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as HttpUrl,sonogram: null == sonogram ? _self.sonogram : sonogram // ignore: cast_nullable_to_non_nullable
as HttpUrl,recordist: null == recordist ? _self.recordist : recordist // ignore: cast_nullable_to_non_nullable
as Credit,licence: null == licence ? _self.licence : licence // ignore: cast_nullable_to_non_nullable
as Licence,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<Credit>,
  ));
}

}


/// Adds pattern-matching-related methods to [Recording].
extension RecordingPatterns on Recording {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recording value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recording() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recording value)  $default,){
final _that = this;
switch (_that) {
case _Recording():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recording value)?  $default,){
final _that = this;
switch (_that) {
case _Recording() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecordingId id,  SoundLane lane,  Option<Credit> kinds,  RecordingQuality quality,  Duration length,  HttpUrl audio,  HttpUrl sonogram,  Credit recordist,  Licence licence,  Option<Credit> place)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recording() when $default != null:
return $default(_that.id,_that.lane,_that.kinds,_that.quality,_that.length,_that.audio,_that.sonogram,_that.recordist,_that.licence,_that.place);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecordingId id,  SoundLane lane,  Option<Credit> kinds,  RecordingQuality quality,  Duration length,  HttpUrl audio,  HttpUrl sonogram,  Credit recordist,  Licence licence,  Option<Credit> place)  $default,) {final _that = this;
switch (_that) {
case _Recording():
return $default(_that.id,_that.lane,_that.kinds,_that.quality,_that.length,_that.audio,_that.sonogram,_that.recordist,_that.licence,_that.place);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecordingId id,  SoundLane lane,  Option<Credit> kinds,  RecordingQuality quality,  Duration length,  HttpUrl audio,  HttpUrl sonogram,  Credit recordist,  Licence licence,  Option<Credit> place)?  $default,) {final _that = this;
switch (_that) {
case _Recording() when $default != null:
return $default(_that.id,_that.lane,_that.kinds,_that.quality,_that.length,_that.audio,_that.sonogram,_that.recordist,_that.licence,_that.place);case _:
  return null;

}
}

}

/// @nodoc


class _Recording implements Recording {
  const _Recording({required this.id, required this.lane, required this.kinds, required this.quality, required this.length, required this.audio, required this.sonogram, required this.recordist, required this.licence, required this.place});
  

@override final  RecordingId id;
@override final  SoundLane lane;
/// The kinds of sound as the recordist tagged them, such as
/// `alarm call`.
@override final  Option<Credit> kinds;
@override final  RecordingQuality quality;
@override final  Duration length;
@override final  HttpUrl audio;
@override final  HttpUrl sonogram;
@override final  Credit recordist;
@override final  Licence licence;
/// Where it was recorded, such as `Indiana, United States`.
@override final  Option<Credit> place;

/// Create a copy of Recording
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordingCopyWith<_Recording> get copyWith => __$RecordingCopyWithImpl<_Recording>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recording&&(identical(other.id, id) || other.id == id)&&(identical(other.lane, lane) || other.lane == lane)&&(identical(other.kinds, kinds) || other.kinds == kinds)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.length, length) || other.length == length)&&(identical(other.audio, audio) || other.audio == audio)&&(identical(other.sonogram, sonogram) || other.sonogram == sonogram)&&(identical(other.recordist, recordist) || other.recordist == recordist)&&(identical(other.licence, licence) || other.licence == licence)&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,lane,kinds,quality,length,audio,sonogram,recordist,licence,place);
}

@override
String toString() {
    return 'Recording(id: $id, lane: $lane, kinds: $kinds, quality: $quality, length: $length, audio: $audio, sonogram: $sonogram, recordist: $recordist, licence: $licence, place: $place)';
}


}

/// @nodoc
abstract mixin class _$RecordingCopyWith<$Res> implements $RecordingCopyWith<$Res> {
  factory _$RecordingCopyWith(_Recording value, $Res Function(_Recording) _then) = __$RecordingCopyWithImpl;
@override @useResult
$Res call({
 RecordingId id, SoundLane lane, Option<Credit> kinds, RecordingQuality quality, Duration length, HttpUrl audio, HttpUrl sonogram, Credit recordist, Licence licence, Option<Credit> place
});




}
/// @nodoc
class __$RecordingCopyWithImpl<$Res>
    implements _$RecordingCopyWith<$Res> {
  __$RecordingCopyWithImpl(this._self, this._then);

  final _Recording _self;
  final $Res Function(_Recording) _then;

/// Create a copy of Recording
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lane = null,Object? kinds = null,Object? quality = null,Object? length = null,Object? audio = null,Object? sonogram = null,Object? recordist = null,Object? licence = null,Object? place = null,}) {
  return _then(_Recording(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as RecordingId,lane: null == lane ? _self.lane : lane // ignore: cast_nullable_to_non_nullable
as SoundLane,kinds: null == kinds ? _self.kinds : kinds // ignore: cast_nullable_to_non_nullable
as Option<Credit>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as RecordingQuality,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as Duration,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as HttpUrl,sonogram: null == sonogram ? _self.sonogram : sonogram // ignore: cast_nullable_to_non_nullable
as HttpUrl,recordist: null == recordist ? _self.recordist : recordist // ignore: cast_nullable_to_non_nullable
as Credit,licence: null == licence ? _self.licence : licence // ignore: cast_nullable_to_non_nullable
as Licence,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as Option<Credit>,
  ));
}


}

// dart format on
