// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$XcRecordingDto {

 String get id; String get file; XcSonogramDto get sono; String get lic; String get type; String get q; String get length; String get rec; String get loc; String get cnt;
/// Create a copy of XcRecordingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XcRecordingDtoCopyWith<XcRecordingDto> get copyWith => _$XcRecordingDtoCopyWithImpl<XcRecordingDto>(this as XcRecordingDto, _$identity);

  /// Serializes this XcRecordingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XcRecordingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XcRecordingDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.file, _this.file) || other.file == _this.file)&&(identical(other.sono, _this.sono) || other.sono == _this.sono)&&(identical(other.lic, _this.lic) || other.lic == _this.lic)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.q, _this.q) || other.q == _this.q)&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.rec, _this.rec) || other.rec == _this.rec)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.cnt, _this.cnt) || other.cnt == _this.cnt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XcRecordingDto;
  return Object.hash(runtimeType,_this.id,_this.file,_this.sono,_this.lic,_this.type,_this.q,_this.length,_this.rec,_this.loc,_this.cnt);
}

@override
String toString() {
  final _this = this as XcRecordingDto;
  return 'XcRecordingDto(id: ${_this.id}, file: ${_this.file}, sono: ${_this.sono}, lic: ${_this.lic}, type: ${_this.type}, q: ${_this.q}, length: ${_this.length}, rec: ${_this.rec}, loc: ${_this.loc}, cnt: ${_this.cnt})';
}


}

/// @nodoc
abstract mixin class $XcRecordingDtoCopyWith<$Res>  {
  factory $XcRecordingDtoCopyWith(XcRecordingDto value, $Res Function(XcRecordingDto) _then) = _$XcRecordingDtoCopyWithImpl;
@useResult
$Res call({
 String id, String file, XcSonogramDto sono, String lic, String type, String q, String length, String rec, String loc, String cnt
});


$XcSonogramDtoCopyWith<$Res> get sono;

}
/// @nodoc
class _$XcRecordingDtoCopyWithImpl<$Res>
    implements $XcRecordingDtoCopyWith<$Res> {
  _$XcRecordingDtoCopyWithImpl(this._self, this._then);

  final XcRecordingDto _self;
  final $Res Function(XcRecordingDto) _then;

/// Create a copy of XcRecordingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? file = null,Object? sono = null,Object? lic = null,Object? type = null,Object? q = null,Object? length = null,Object? rec = null,Object? loc = null,Object? cnt = null,}) {
  return _then(XcRecordingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as String,sono: null == sono ? _self.sono : sono // ignore: cast_nullable_to_non_nullable
as XcSonogramDto,lic: null == lic ? _self.lic : lic // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,q: null == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as String,rec: null == rec ? _self.rec : rec // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cnt: null == cnt ? _self.cnt : cnt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of XcRecordingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XcSonogramDtoCopyWith<$Res> get sono {
  
  return $XcSonogramDtoCopyWith<$Res>(_self.sono, (value) {
    return _then(_self.copyWith(sono: value));
  });
}
}


/// Adds pattern-matching-related methods to [XcRecordingDto].
extension XcRecordingDtoPatterns on XcRecordingDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XcRecordingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XcRecordingDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XcRecordingDto value)  $default,){
final _that = this;
switch (_that) {
case _XcRecordingDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XcRecordingDto value)?  $default,){
final _that = this;
switch (_that) {
case _XcRecordingDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String file,  XcSonogramDto sono,  String lic,  String type,  String q,  String length,  String rec,  String loc,  String cnt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XcRecordingDto() when $default != null:
return $default(_that.id,_that.file,_that.sono,_that.lic,_that.type,_that.q,_that.length,_that.rec,_that.loc,_that.cnt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String file,  XcSonogramDto sono,  String lic,  String type,  String q,  String length,  String rec,  String loc,  String cnt)  $default,) {final _that = this;
switch (_that) {
case _XcRecordingDto():
return $default(_that.id,_that.file,_that.sono,_that.lic,_that.type,_that.q,_that.length,_that.rec,_that.loc,_that.cnt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String file,  XcSonogramDto sono,  String lic,  String type,  String q,  String length,  String rec,  String loc,  String cnt)?  $default,) {final _that = this;
switch (_that) {
case _XcRecordingDto() when $default != null:
return $default(_that.id,_that.file,_that.sono,_that.lic,_that.type,_that.q,_that.length,_that.rec,_that.loc,_that.cnt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XcRecordingDto implements XcRecordingDto {
  const _XcRecordingDto({required this.id, required this.file, required this.sono, required this.lic, this.type = '', this.q = '', this.length = '', this.rec = '', this.loc = '', this.cnt = ''});
  factory _XcRecordingDto.fromJson(Map<String, dynamic> json) => _$XcRecordingDtoFromJson(json);

@override final  String id;
@override final  String file;
@override final  XcSonogramDto sono;
@override final  String lic;
@override@JsonKey() final  String type;
@override@JsonKey() final  String q;
@override@JsonKey() final  String length;
@override@JsonKey() final  String rec;
@override@JsonKey() final  String loc;
@override@JsonKey() final  String cnt;

/// Create a copy of XcRecordingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XcRecordingDtoCopyWith<_XcRecordingDto> get copyWith => __$XcRecordingDtoCopyWithImpl<_XcRecordingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XcRecordingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XcRecordingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.file, file) || other.file == file)&&(identical(other.sono, sono) || other.sono == sono)&&(identical(other.lic, lic) || other.lic == lic)&&(identical(other.type, type) || other.type == type)&&(identical(other.q, q) || other.q == q)&&(identical(other.length, length) || other.length == length)&&(identical(other.rec, rec) || other.rec == rec)&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.cnt, cnt) || other.cnt == cnt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,file,sono,lic,type,q,length,rec,loc,cnt);
}

@override
String toString() {
    return 'XcRecordingDto(id: $id, file: $file, sono: $sono, lic: $lic, type: $type, q: $q, length: $length, rec: $rec, loc: $loc, cnt: $cnt)';
}


}

/// @nodoc
abstract mixin class _$XcRecordingDtoCopyWith<$Res> implements $XcRecordingDtoCopyWith<$Res> {
  factory _$XcRecordingDtoCopyWith(_XcRecordingDto value, $Res Function(_XcRecordingDto) _then) = __$XcRecordingDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String file, XcSonogramDto sono, String lic, String type, String q, String length, String rec, String loc, String cnt
});


@override $XcSonogramDtoCopyWith<$Res> get sono;

}
/// @nodoc
class __$XcRecordingDtoCopyWithImpl<$Res>
    implements _$XcRecordingDtoCopyWith<$Res> {
  __$XcRecordingDtoCopyWithImpl(this._self, this._then);

  final _XcRecordingDto _self;
  final $Res Function(_XcRecordingDto) _then;

/// Create a copy of XcRecordingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? file = null,Object? sono = null,Object? lic = null,Object? type = null,Object? q = null,Object? length = null,Object? rec = null,Object? loc = null,Object? cnt = null,}) {
  return _then(_XcRecordingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as String,sono: null == sono ? _self.sono : sono // ignore: cast_nullable_to_non_nullable
as XcSonogramDto,lic: null == lic ? _self.lic : lic // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,q: null == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String,length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as String,rec: null == rec ? _self.rec : rec // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cnt: null == cnt ? _self.cnt : cnt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of XcRecordingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$XcSonogramDtoCopyWith<$Res> get sono {
  
  return $XcSonogramDtoCopyWith<$Res>(_self.sono, (value) {
    return _then(_self.copyWith(sono: value));
  });
}
}


/// @nodoc
mixin _$XcSonogramDto {

 String get med; String get large;
/// Create a copy of XcSonogramDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$XcSonogramDtoCopyWith<XcSonogramDto> get copyWith => _$XcSonogramDtoCopyWithImpl<XcSonogramDto>(this as XcSonogramDto, _$identity);

  /// Serializes this XcSonogramDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as XcSonogramDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is XcSonogramDto&&(identical(other.med, _this.med) || other.med == _this.med)&&(identical(other.large, _this.large) || other.large == _this.large));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as XcSonogramDto;
  return Object.hash(runtimeType,_this.med,_this.large);
}

@override
String toString() {
  final _this = this as XcSonogramDto;
  return 'XcSonogramDto(med: ${_this.med}, large: ${_this.large})';
}


}

/// @nodoc
abstract mixin class $XcSonogramDtoCopyWith<$Res>  {
  factory $XcSonogramDtoCopyWith(XcSonogramDto value, $Res Function(XcSonogramDto) _then) = _$XcSonogramDtoCopyWithImpl;
@useResult
$Res call({
 String med, String large
});




}
/// @nodoc
class _$XcSonogramDtoCopyWithImpl<$Res>
    implements $XcSonogramDtoCopyWith<$Res> {
  _$XcSonogramDtoCopyWithImpl(this._self, this._then);

  final XcSonogramDto _self;
  final $Res Function(XcSonogramDto) _then;

/// Create a copy of XcSonogramDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? med = null,Object? large = null,}) {
  return _then(XcSonogramDto(
med: null == med ? _self.med : med // ignore: cast_nullable_to_non_nullable
as String,large: null == large ? _self.large : large // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [XcSonogramDto].
extension XcSonogramDtoPatterns on XcSonogramDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _XcSonogramDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _XcSonogramDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _XcSonogramDto value)  $default,){
final _that = this;
switch (_that) {
case _XcSonogramDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _XcSonogramDto value)?  $default,){
final _that = this;
switch (_that) {
case _XcSonogramDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String med,  String large)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _XcSonogramDto() when $default != null:
return $default(_that.med,_that.large);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String med,  String large)  $default,) {final _that = this;
switch (_that) {
case _XcSonogramDto():
return $default(_that.med,_that.large);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String med,  String large)?  $default,) {final _that = this;
switch (_that) {
case _XcSonogramDto() when $default != null:
return $default(_that.med,_that.large);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _XcSonogramDto implements XcSonogramDto {
  const _XcSonogramDto({required this.med, this.large = ''});
  factory _XcSonogramDto.fromJson(Map<String, dynamic> json) => _$XcSonogramDtoFromJson(json);

@override final  String med;
@override@JsonKey() final  String large;

/// Create a copy of XcSonogramDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$XcSonogramDtoCopyWith<_XcSonogramDto> get copyWith => __$XcSonogramDtoCopyWithImpl<_XcSonogramDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$XcSonogramDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _XcSonogramDto&&(identical(other.med, med) || other.med == med)&&(identical(other.large, large) || other.large == large));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,med,large);
}

@override
String toString() {
    return 'XcSonogramDto(med: $med, large: $large)';
}


}

/// @nodoc
abstract mixin class _$XcSonogramDtoCopyWith<$Res> implements $XcSonogramDtoCopyWith<$Res> {
  factory _$XcSonogramDtoCopyWith(_XcSonogramDto value, $Res Function(_XcSonogramDto) _then) = __$XcSonogramDtoCopyWithImpl;
@override @useResult
$Res call({
 String med, String large
});




}
/// @nodoc
class __$XcSonogramDtoCopyWithImpl<$Res>
    implements _$XcSonogramDtoCopyWith<$Res> {
  __$XcSonogramDtoCopyWithImpl(this._self, this._then);

  final _XcSonogramDto _self;
  final $Res Function(_XcSonogramDto) _then;

/// Create a copy of XcSonogramDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? med = null,Object? large = null,}) {
  return _then(_XcSonogramDto(
med: null == med ? _self.med : med // ignore: cast_nullable_to_non_nullable
as String,large: null == large ? _self.large : large // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TaxonDto {

 int get id; String get name;@JsonKey(name: 'default_photo') InatPhotoDto? get defaultPhoto;@JsonKey(name: 'taxon_photos') List<TaxonPhotoDto> get taxonPhotos;
/// Create a copy of TaxonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaxonDtoCopyWith<TaxonDto> get copyWith => _$TaxonDtoCopyWithImpl<TaxonDto>(this as TaxonDto, _$identity);

  /// Serializes this TaxonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaxonDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaxonDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.defaultPhoto, _this.defaultPhoto) || other.defaultPhoto == _this.defaultPhoto)&&const DeepCollectionEquality().equals(other.taxonPhotos, _this.taxonPhotos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaxonDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.defaultPhoto,const DeepCollectionEquality().hash(_this.taxonPhotos));
}

@override
String toString() {
  final _this = this as TaxonDto;
  return 'TaxonDto(id: ${_this.id}, name: ${_this.name}, defaultPhoto: ${_this.defaultPhoto}, taxonPhotos: ${_this.taxonPhotos})';
}


}

/// @nodoc
abstract mixin class $TaxonDtoCopyWith<$Res>  {
  factory $TaxonDtoCopyWith(TaxonDto value, $Res Function(TaxonDto) _then) = _$TaxonDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(name: 'default_photo') InatPhotoDto? defaultPhoto,@JsonKey(name: 'taxon_photos') List<TaxonPhotoDto> taxonPhotos
});


$InatPhotoDtoCopyWith<$Res>? get defaultPhoto;

}
/// @nodoc
class _$TaxonDtoCopyWithImpl<$Res>
    implements $TaxonDtoCopyWith<$Res> {
  _$TaxonDtoCopyWithImpl(this._self, this._then);

  final TaxonDto _self;
  final $Res Function(TaxonDto) _then;

/// Create a copy of TaxonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? defaultPhoto = freezed,Object? taxonPhotos = null,}) {
  return _then(TaxonDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,defaultPhoto: freezed == defaultPhoto ? _self.defaultPhoto : defaultPhoto // ignore: cast_nullable_to_non_nullable
as InatPhotoDto?,taxonPhotos: null == taxonPhotos ? _self.taxonPhotos : taxonPhotos // ignore: cast_nullable_to_non_nullable
as List<TaxonPhotoDto>,
  ));
}
/// Create a copy of TaxonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InatPhotoDtoCopyWith<$Res>? get defaultPhoto {
    if (_self.defaultPhoto == null) {
    return null;
  }

  return $InatPhotoDtoCopyWith<$Res>(_self.defaultPhoto!, (value) {
    return _then(_self.copyWith(defaultPhoto: value));
  });
}
}


/// Adds pattern-matching-related methods to [TaxonDto].
extension TaxonDtoPatterns on TaxonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaxonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaxonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaxonDto value)  $default,){
final _that = this;
switch (_that) {
case _TaxonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaxonDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaxonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'default_photo')  InatPhotoDto? defaultPhoto, @JsonKey(name: 'taxon_photos')  List<TaxonPhotoDto> taxonPhotos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaxonDto() when $default != null:
return $default(_that.id,_that.name,_that.defaultPhoto,_that.taxonPhotos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(name: 'default_photo')  InatPhotoDto? defaultPhoto, @JsonKey(name: 'taxon_photos')  List<TaxonPhotoDto> taxonPhotos)  $default,) {final _that = this;
switch (_that) {
case _TaxonDto():
return $default(_that.id,_that.name,_that.defaultPhoto,_that.taxonPhotos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(name: 'default_photo')  InatPhotoDto? defaultPhoto, @JsonKey(name: 'taxon_photos')  List<TaxonPhotoDto> taxonPhotos)?  $default,) {final _that = this;
switch (_that) {
case _TaxonDto() when $default != null:
return $default(_that.id,_that.name,_that.defaultPhoto,_that.taxonPhotos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaxonDto implements TaxonDto {
  const _TaxonDto({required this.id, required this.name, @JsonKey(name: 'default_photo') this.defaultPhoto, @JsonKey(name: 'taxon_photos')  List<TaxonPhotoDto> taxonPhotos = const <TaxonPhotoDto>[]}): _taxonPhotos = taxonPhotos;
  factory _TaxonDto.fromJson(Map<String, dynamic> json) => _$TaxonDtoFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(name: 'default_photo') final  InatPhotoDto? defaultPhoto;
 final  List<TaxonPhotoDto> _taxonPhotos;
@override@JsonKey(name: 'taxon_photos') List<TaxonPhotoDto> get taxonPhotos {
  if (_taxonPhotos is EqualUnmodifiableListView) return _taxonPhotos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_taxonPhotos);
}


/// Create a copy of TaxonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaxonDtoCopyWith<_TaxonDto> get copyWith => __$TaxonDtoCopyWithImpl<_TaxonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaxonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaxonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.defaultPhoto, defaultPhoto) || other.defaultPhoto == defaultPhoto)&&const DeepCollectionEquality().equals(other.taxonPhotos, _taxonPhotos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,defaultPhoto,const DeepCollectionEquality().hash(_taxonPhotos));
}

@override
String toString() {
    return 'TaxonDto(id: $id, name: $name, defaultPhoto: $defaultPhoto, taxonPhotos: $taxonPhotos)';
}


}

/// @nodoc
abstract mixin class _$TaxonDtoCopyWith<$Res> implements $TaxonDtoCopyWith<$Res> {
  factory _$TaxonDtoCopyWith(_TaxonDto value, $Res Function(_TaxonDto) _then) = __$TaxonDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(name: 'default_photo') InatPhotoDto? defaultPhoto,@JsonKey(name: 'taxon_photos') List<TaxonPhotoDto> taxonPhotos
});


@override $InatPhotoDtoCopyWith<$Res>? get defaultPhoto;

}
/// @nodoc
class __$TaxonDtoCopyWithImpl<$Res>
    implements _$TaxonDtoCopyWith<$Res> {
  __$TaxonDtoCopyWithImpl(this._self, this._then);

  final _TaxonDto _self;
  final $Res Function(_TaxonDto) _then;

/// Create a copy of TaxonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? defaultPhoto = freezed,Object? taxonPhotos = null,}) {
  return _then(_TaxonDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,defaultPhoto: freezed == defaultPhoto ? _self.defaultPhoto : defaultPhoto // ignore: cast_nullable_to_non_nullable
as InatPhotoDto?,taxonPhotos: null == taxonPhotos ? _self._taxonPhotos : taxonPhotos // ignore: cast_nullable_to_non_nullable
as List<TaxonPhotoDto>,
  ));
}

/// Create a copy of TaxonDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InatPhotoDtoCopyWith<$Res>? get defaultPhoto {
    if (_self.defaultPhoto == null) {
    return null;
  }

  return $InatPhotoDtoCopyWith<$Res>(_self.defaultPhoto!, (value) {
    return _then(_self.copyWith(defaultPhoto: value));
  });
}
}


/// @nodoc
mixin _$TaxonPhotoDto {

 InatPhotoDto get photo;
/// Create a copy of TaxonPhotoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaxonPhotoDtoCopyWith<TaxonPhotoDto> get copyWith => _$TaxonPhotoDtoCopyWithImpl<TaxonPhotoDto>(this as TaxonPhotoDto, _$identity);

  /// Serializes this TaxonPhotoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TaxonPhotoDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaxonPhotoDto&&(identical(other.photo, _this.photo) || other.photo == _this.photo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TaxonPhotoDto;
  return Object.hash(runtimeType,_this.photo);
}

@override
String toString() {
  final _this = this as TaxonPhotoDto;
  return 'TaxonPhotoDto(photo: ${_this.photo})';
}


}

/// @nodoc
abstract mixin class $TaxonPhotoDtoCopyWith<$Res>  {
  factory $TaxonPhotoDtoCopyWith(TaxonPhotoDto value, $Res Function(TaxonPhotoDto) _then) = _$TaxonPhotoDtoCopyWithImpl;
@useResult
$Res call({
 InatPhotoDto photo
});


$InatPhotoDtoCopyWith<$Res> get photo;

}
/// @nodoc
class _$TaxonPhotoDtoCopyWithImpl<$Res>
    implements $TaxonPhotoDtoCopyWith<$Res> {
  _$TaxonPhotoDtoCopyWithImpl(this._self, this._then);

  final TaxonPhotoDto _self;
  final $Res Function(TaxonPhotoDto) _then;

/// Create a copy of TaxonPhotoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? photo = null,}) {
  return _then(TaxonPhotoDto(
photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as InatPhotoDto,
  ));
}
/// Create a copy of TaxonPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InatPhotoDtoCopyWith<$Res> get photo {
  
  return $InatPhotoDtoCopyWith<$Res>(_self.photo, (value) {
    return _then(_self.copyWith(photo: value));
  });
}
}


/// Adds pattern-matching-related methods to [TaxonPhotoDto].
extension TaxonPhotoDtoPatterns on TaxonPhotoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaxonPhotoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaxonPhotoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaxonPhotoDto value)  $default,){
final _that = this;
switch (_that) {
case _TaxonPhotoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaxonPhotoDto value)?  $default,){
final _that = this;
switch (_that) {
case _TaxonPhotoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InatPhotoDto photo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaxonPhotoDto() when $default != null:
return $default(_that.photo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InatPhotoDto photo)  $default,) {final _that = this;
switch (_that) {
case _TaxonPhotoDto():
return $default(_that.photo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InatPhotoDto photo)?  $default,) {final _that = this;
switch (_that) {
case _TaxonPhotoDto() when $default != null:
return $default(_that.photo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaxonPhotoDto implements TaxonPhotoDto {
  const _TaxonPhotoDto({required this.photo});
  factory _TaxonPhotoDto.fromJson(Map<String, dynamic> json) => _$TaxonPhotoDtoFromJson(json);

@override final  InatPhotoDto photo;

/// Create a copy of TaxonPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaxonPhotoDtoCopyWith<_TaxonPhotoDto> get copyWith => __$TaxonPhotoDtoCopyWithImpl<_TaxonPhotoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaxonPhotoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaxonPhotoDto&&(identical(other.photo, photo) || other.photo == photo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,photo);
}

@override
String toString() {
    return 'TaxonPhotoDto(photo: $photo)';
}


}

/// @nodoc
abstract mixin class _$TaxonPhotoDtoCopyWith<$Res> implements $TaxonPhotoDtoCopyWith<$Res> {
  factory _$TaxonPhotoDtoCopyWith(_TaxonPhotoDto value, $Res Function(_TaxonPhotoDto) _then) = __$TaxonPhotoDtoCopyWithImpl;
@override @useResult
$Res call({
 InatPhotoDto photo
});


@override $InatPhotoDtoCopyWith<$Res> get photo;

}
/// @nodoc
class __$TaxonPhotoDtoCopyWithImpl<$Res>
    implements _$TaxonPhotoDtoCopyWith<$Res> {
  __$TaxonPhotoDtoCopyWithImpl(this._self, this._then);

  final _TaxonPhotoDto _self;
  final $Res Function(_TaxonPhotoDto) _then;

/// Create a copy of TaxonPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? photo = null,}) {
  return _then(_TaxonPhotoDto(
photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as InatPhotoDto,
  ));
}

/// Create a copy of TaxonPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InatPhotoDtoCopyWith<$Res> get photo {
  
  return $InatPhotoDtoCopyWith<$Res>(_self.photo, (value) {
    return _then(_self.copyWith(photo: value));
  });
}
}


/// @nodoc
mixin _$InatPhotoDto {

@JsonKey(name: 'medium_url') String? get mediumUrl;@JsonKey(name: 'license_code') String? get licenseCode; String get attribution;
/// Create a copy of InatPhotoDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InatPhotoDtoCopyWith<InatPhotoDto> get copyWith => _$InatPhotoDtoCopyWithImpl<InatPhotoDto>(this as InatPhotoDto, _$identity);

  /// Serializes this InatPhotoDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InatPhotoDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InatPhotoDto&&(identical(other.mediumUrl, _this.mediumUrl) || other.mediumUrl == _this.mediumUrl)&&(identical(other.licenseCode, _this.licenseCode) || other.licenseCode == _this.licenseCode)&&(identical(other.attribution, _this.attribution) || other.attribution == _this.attribution));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InatPhotoDto;
  return Object.hash(runtimeType,_this.mediumUrl,_this.licenseCode,_this.attribution);
}

@override
String toString() {
  final _this = this as InatPhotoDto;
  return 'InatPhotoDto(mediumUrl: ${_this.mediumUrl}, licenseCode: ${_this.licenseCode}, attribution: ${_this.attribution})';
}


}

/// @nodoc
abstract mixin class $InatPhotoDtoCopyWith<$Res>  {
  factory $InatPhotoDtoCopyWith(InatPhotoDto value, $Res Function(InatPhotoDto) _then) = _$InatPhotoDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'medium_url') String? mediumUrl,@JsonKey(name: 'license_code') String? licenseCode, String attribution
});




}
/// @nodoc
class _$InatPhotoDtoCopyWithImpl<$Res>
    implements $InatPhotoDtoCopyWith<$Res> {
  _$InatPhotoDtoCopyWithImpl(this._self, this._then);

  final InatPhotoDto _self;
  final $Res Function(InatPhotoDto) _then;

/// Create a copy of InatPhotoDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mediumUrl = freezed,Object? licenseCode = freezed,Object? attribution = null,}) {
  return _then(InatPhotoDto(
mediumUrl: freezed == mediumUrl ? _self.mediumUrl : mediumUrl // ignore: cast_nullable_to_non_nullable
as String?,licenseCode: freezed == licenseCode ? _self.licenseCode : licenseCode // ignore: cast_nullable_to_non_nullable
as String?,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InatPhotoDto].
extension InatPhotoDtoPatterns on InatPhotoDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InatPhotoDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InatPhotoDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InatPhotoDto value)  $default,){
final _that = this;
switch (_that) {
case _InatPhotoDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InatPhotoDto value)?  $default,){
final _that = this;
switch (_that) {
case _InatPhotoDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'medium_url')  String? mediumUrl, @JsonKey(name: 'license_code')  String? licenseCode,  String attribution)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InatPhotoDto() when $default != null:
return $default(_that.mediumUrl,_that.licenseCode,_that.attribution);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'medium_url')  String? mediumUrl, @JsonKey(name: 'license_code')  String? licenseCode,  String attribution)  $default,) {final _that = this;
switch (_that) {
case _InatPhotoDto():
return $default(_that.mediumUrl,_that.licenseCode,_that.attribution);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'medium_url')  String? mediumUrl, @JsonKey(name: 'license_code')  String? licenseCode,  String attribution)?  $default,) {final _that = this;
switch (_that) {
case _InatPhotoDto() when $default != null:
return $default(_that.mediumUrl,_that.licenseCode,_that.attribution);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InatPhotoDto implements InatPhotoDto {
  const _InatPhotoDto({@JsonKey(name: 'medium_url') this.mediumUrl, @JsonKey(name: 'license_code') this.licenseCode, this.attribution = ''});
  factory _InatPhotoDto.fromJson(Map<String, dynamic> json) => _$InatPhotoDtoFromJson(json);

@override@JsonKey(name: 'medium_url') final  String? mediumUrl;
@override@JsonKey(name: 'license_code') final  String? licenseCode;
@override@JsonKey() final  String attribution;

/// Create a copy of InatPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InatPhotoDtoCopyWith<_InatPhotoDto> get copyWith => __$InatPhotoDtoCopyWithImpl<_InatPhotoDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InatPhotoDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InatPhotoDto&&(identical(other.mediumUrl, mediumUrl) || other.mediumUrl == mediumUrl)&&(identical(other.licenseCode, licenseCode) || other.licenseCode == licenseCode)&&(identical(other.attribution, attribution) || other.attribution == attribution));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mediumUrl,licenseCode,attribution);
}

@override
String toString() {
    return 'InatPhotoDto(mediumUrl: $mediumUrl, licenseCode: $licenseCode, attribution: $attribution)';
}


}

/// @nodoc
abstract mixin class _$InatPhotoDtoCopyWith<$Res> implements $InatPhotoDtoCopyWith<$Res> {
  factory _$InatPhotoDtoCopyWith(_InatPhotoDto value, $Res Function(_InatPhotoDto) _then) = __$InatPhotoDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'medium_url') String? mediumUrl,@JsonKey(name: 'license_code') String? licenseCode, String attribution
});




}
/// @nodoc
class __$InatPhotoDtoCopyWithImpl<$Res>
    implements _$InatPhotoDtoCopyWith<$Res> {
  __$InatPhotoDtoCopyWithImpl(this._self, this._then);

  final _InatPhotoDto _self;
  final $Res Function(_InatPhotoDto) _then;

/// Create a copy of InatPhotoDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mediumUrl = freezed,Object? licenseCode = freezed,Object? attribution = null,}) {
  return _then(_InatPhotoDto(
mediumUrl: freezed == mediumUrl ? _self.mediumUrl : mediumUrl // ignore: cast_nullable_to_non_nullable
as String?,licenseCode: freezed == licenseCode ? _self.licenseCode : licenseCode // ignore: cast_nullable_to_non_nullable
as String?,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$WikiSummaryDto {

 String get type; String get extract;@JsonKey(name: 'content_urls') WikiUrlsDto? get urls;
/// Create a copy of WikiSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WikiSummaryDtoCopyWith<WikiSummaryDto> get copyWith => _$WikiSummaryDtoCopyWithImpl<WikiSummaryDto>(this as WikiSummaryDto, _$identity);

  /// Serializes this WikiSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WikiSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WikiSummaryDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.extract, _this.extract) || other.extract == _this.extract)&&(identical(other.urls, _this.urls) || other.urls == _this.urls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WikiSummaryDto;
  return Object.hash(runtimeType,_this.type,_this.extract,_this.urls);
}

@override
String toString() {
  final _this = this as WikiSummaryDto;
  return 'WikiSummaryDto(type: ${_this.type}, extract: ${_this.extract}, urls: ${_this.urls})';
}


}

/// @nodoc
abstract mixin class $WikiSummaryDtoCopyWith<$Res>  {
  factory $WikiSummaryDtoCopyWith(WikiSummaryDto value, $Res Function(WikiSummaryDto) _then) = _$WikiSummaryDtoCopyWithImpl;
@useResult
$Res call({
 String type, String extract,@JsonKey(name: 'content_urls') WikiUrlsDto? urls
});


$WikiUrlsDtoCopyWith<$Res>? get urls;

}
/// @nodoc
class _$WikiSummaryDtoCopyWithImpl<$Res>
    implements $WikiSummaryDtoCopyWith<$Res> {
  _$WikiSummaryDtoCopyWithImpl(this._self, this._then);

  final WikiSummaryDto _self;
  final $Res Function(WikiSummaryDto) _then;

/// Create a copy of WikiSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? extract = null,Object? urls = freezed,}) {
  return _then(WikiSummaryDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,extract: null == extract ? _self.extract : extract // ignore: cast_nullable_to_non_nullable
as String,urls: freezed == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as WikiUrlsDto?,
  ));
}
/// Create a copy of WikiSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WikiUrlsDtoCopyWith<$Res>? get urls {
    if (_self.urls == null) {
    return null;
  }

  return $WikiUrlsDtoCopyWith<$Res>(_self.urls!, (value) {
    return _then(_self.copyWith(urls: value));
  });
}
}


/// Adds pattern-matching-related methods to [WikiSummaryDto].
extension WikiSummaryDtoPatterns on WikiSummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WikiSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WikiSummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WikiSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _WikiSummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WikiSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _WikiSummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String extract, @JsonKey(name: 'content_urls')  WikiUrlsDto? urls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WikiSummaryDto() when $default != null:
return $default(_that.type,_that.extract,_that.urls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String extract, @JsonKey(name: 'content_urls')  WikiUrlsDto? urls)  $default,) {final _that = this;
switch (_that) {
case _WikiSummaryDto():
return $default(_that.type,_that.extract,_that.urls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String extract, @JsonKey(name: 'content_urls')  WikiUrlsDto? urls)?  $default,) {final _that = this;
switch (_that) {
case _WikiSummaryDto() when $default != null:
return $default(_that.type,_that.extract,_that.urls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WikiSummaryDto implements WikiSummaryDto {
  const _WikiSummaryDto({this.type = '', this.extract = '', @JsonKey(name: 'content_urls') this.urls});
  factory _WikiSummaryDto.fromJson(Map<String, dynamic> json) => _$WikiSummaryDtoFromJson(json);

@override@JsonKey() final  String type;
@override@JsonKey() final  String extract;
@override@JsonKey(name: 'content_urls') final  WikiUrlsDto? urls;

/// Create a copy of WikiSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WikiSummaryDtoCopyWith<_WikiSummaryDto> get copyWith => __$WikiSummaryDtoCopyWithImpl<_WikiSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WikiSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WikiSummaryDto&&(identical(other.type, type) || other.type == type)&&(identical(other.extract, extract) || other.extract == extract)&&(identical(other.urls, urls) || other.urls == urls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,extract,urls);
}

@override
String toString() {
    return 'WikiSummaryDto(type: $type, extract: $extract, urls: $urls)';
}


}

/// @nodoc
abstract mixin class _$WikiSummaryDtoCopyWith<$Res> implements $WikiSummaryDtoCopyWith<$Res> {
  factory _$WikiSummaryDtoCopyWith(_WikiSummaryDto value, $Res Function(_WikiSummaryDto) _then) = __$WikiSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, String extract,@JsonKey(name: 'content_urls') WikiUrlsDto? urls
});


@override $WikiUrlsDtoCopyWith<$Res>? get urls;

}
/// @nodoc
class __$WikiSummaryDtoCopyWithImpl<$Res>
    implements _$WikiSummaryDtoCopyWith<$Res> {
  __$WikiSummaryDtoCopyWithImpl(this._self, this._then);

  final _WikiSummaryDto _self;
  final $Res Function(_WikiSummaryDto) _then;

/// Create a copy of WikiSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? extract = null,Object? urls = freezed,}) {
  return _then(_WikiSummaryDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,extract: null == extract ? _self.extract : extract // ignore: cast_nullable_to_non_nullable
as String,urls: freezed == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as WikiUrlsDto?,
  ));
}

/// Create a copy of WikiSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WikiUrlsDtoCopyWith<$Res>? get urls {
    if (_self.urls == null) {
    return null;
  }

  return $WikiUrlsDtoCopyWith<$Res>(_self.urls!, (value) {
    return _then(_self.copyWith(urls: value));
  });
}
}


/// @nodoc
mixin _$WikiUrlsDto {

 WikiUrlDto get desktop;
/// Create a copy of WikiUrlsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WikiUrlsDtoCopyWith<WikiUrlsDto> get copyWith => _$WikiUrlsDtoCopyWithImpl<WikiUrlsDto>(this as WikiUrlsDto, _$identity);

  /// Serializes this WikiUrlsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WikiUrlsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WikiUrlsDto&&(identical(other.desktop, _this.desktop) || other.desktop == _this.desktop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WikiUrlsDto;
  return Object.hash(runtimeType,_this.desktop);
}

@override
String toString() {
  final _this = this as WikiUrlsDto;
  return 'WikiUrlsDto(desktop: ${_this.desktop})';
}


}

/// @nodoc
abstract mixin class $WikiUrlsDtoCopyWith<$Res>  {
  factory $WikiUrlsDtoCopyWith(WikiUrlsDto value, $Res Function(WikiUrlsDto) _then) = _$WikiUrlsDtoCopyWithImpl;
@useResult
$Res call({
 WikiUrlDto desktop
});


$WikiUrlDtoCopyWith<$Res> get desktop;

}
/// @nodoc
class _$WikiUrlsDtoCopyWithImpl<$Res>
    implements $WikiUrlsDtoCopyWith<$Res> {
  _$WikiUrlsDtoCopyWithImpl(this._self, this._then);

  final WikiUrlsDto _self;
  final $Res Function(WikiUrlsDto) _then;

/// Create a copy of WikiUrlsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? desktop = null,}) {
  return _then(WikiUrlsDto(
desktop: null == desktop ? _self.desktop : desktop // ignore: cast_nullable_to_non_nullable
as WikiUrlDto,
  ));
}
/// Create a copy of WikiUrlsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WikiUrlDtoCopyWith<$Res> get desktop {
  
  return $WikiUrlDtoCopyWith<$Res>(_self.desktop, (value) {
    return _then(_self.copyWith(desktop: value));
  });
}
}


/// Adds pattern-matching-related methods to [WikiUrlsDto].
extension WikiUrlsDtoPatterns on WikiUrlsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WikiUrlsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WikiUrlsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WikiUrlsDto value)  $default,){
final _that = this;
switch (_that) {
case _WikiUrlsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WikiUrlsDto value)?  $default,){
final _that = this;
switch (_that) {
case _WikiUrlsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WikiUrlDto desktop)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WikiUrlsDto() when $default != null:
return $default(_that.desktop);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WikiUrlDto desktop)  $default,) {final _that = this;
switch (_that) {
case _WikiUrlsDto():
return $default(_that.desktop);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WikiUrlDto desktop)?  $default,) {final _that = this;
switch (_that) {
case _WikiUrlsDto() when $default != null:
return $default(_that.desktop);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WikiUrlsDto implements WikiUrlsDto {
  const _WikiUrlsDto({required this.desktop});
  factory _WikiUrlsDto.fromJson(Map<String, dynamic> json) => _$WikiUrlsDtoFromJson(json);

@override final  WikiUrlDto desktop;

/// Create a copy of WikiUrlsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WikiUrlsDtoCopyWith<_WikiUrlsDto> get copyWith => __$WikiUrlsDtoCopyWithImpl<_WikiUrlsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WikiUrlsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WikiUrlsDto&&(identical(other.desktop, desktop) || other.desktop == desktop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,desktop);
}

@override
String toString() {
    return 'WikiUrlsDto(desktop: $desktop)';
}


}

/// @nodoc
abstract mixin class _$WikiUrlsDtoCopyWith<$Res> implements $WikiUrlsDtoCopyWith<$Res> {
  factory _$WikiUrlsDtoCopyWith(_WikiUrlsDto value, $Res Function(_WikiUrlsDto) _then) = __$WikiUrlsDtoCopyWithImpl;
@override @useResult
$Res call({
 WikiUrlDto desktop
});


@override $WikiUrlDtoCopyWith<$Res> get desktop;

}
/// @nodoc
class __$WikiUrlsDtoCopyWithImpl<$Res>
    implements _$WikiUrlsDtoCopyWith<$Res> {
  __$WikiUrlsDtoCopyWithImpl(this._self, this._then);

  final _WikiUrlsDto _self;
  final $Res Function(_WikiUrlsDto) _then;

/// Create a copy of WikiUrlsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? desktop = null,}) {
  return _then(_WikiUrlsDto(
desktop: null == desktop ? _self.desktop : desktop // ignore: cast_nullable_to_non_nullable
as WikiUrlDto,
  ));
}

/// Create a copy of WikiUrlsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WikiUrlDtoCopyWith<$Res> get desktop {
  
  return $WikiUrlDtoCopyWith<$Res>(_self.desktop, (value) {
    return _then(_self.copyWith(desktop: value));
  });
}
}


/// @nodoc
mixin _$WikiUrlDto {

 String get page;
/// Create a copy of WikiUrlDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WikiUrlDtoCopyWith<WikiUrlDto> get copyWith => _$WikiUrlDtoCopyWithImpl<WikiUrlDto>(this as WikiUrlDto, _$identity);

  /// Serializes this WikiUrlDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WikiUrlDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WikiUrlDto&&(identical(other.page, _this.page) || other.page == _this.page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WikiUrlDto;
  return Object.hash(runtimeType,_this.page);
}

@override
String toString() {
  final _this = this as WikiUrlDto;
  return 'WikiUrlDto(page: ${_this.page})';
}


}

/// @nodoc
abstract mixin class $WikiUrlDtoCopyWith<$Res>  {
  factory $WikiUrlDtoCopyWith(WikiUrlDto value, $Res Function(WikiUrlDto) _then) = _$WikiUrlDtoCopyWithImpl;
@useResult
$Res call({
 String page
});




}
/// @nodoc
class _$WikiUrlDtoCopyWithImpl<$Res>
    implements $WikiUrlDtoCopyWith<$Res> {
  _$WikiUrlDtoCopyWithImpl(this._self, this._then);

  final WikiUrlDto _self;
  final $Res Function(WikiUrlDto) _then;

/// Create a copy of WikiUrlDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,}) {
  return _then(WikiUrlDto(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WikiUrlDto].
extension WikiUrlDtoPatterns on WikiUrlDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WikiUrlDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WikiUrlDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WikiUrlDto value)  $default,){
final _that = this;
switch (_that) {
case _WikiUrlDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WikiUrlDto value)?  $default,){
final _that = this;
switch (_that) {
case _WikiUrlDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String page)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WikiUrlDto() when $default != null:
return $default(_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String page)  $default,) {final _that = this;
switch (_that) {
case _WikiUrlDto():
return $default(_that.page);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String page)?  $default,) {final _that = this;
switch (_that) {
case _WikiUrlDto() when $default != null:
return $default(_that.page);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WikiUrlDto implements WikiUrlDto {
  const _WikiUrlDto({required this.page});
  factory _WikiUrlDto.fromJson(Map<String, dynamic> json) => _$WikiUrlDtoFromJson(json);

@override final  String page;

/// Create a copy of WikiUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WikiUrlDtoCopyWith<_WikiUrlDto> get copyWith => __$WikiUrlDtoCopyWithImpl<_WikiUrlDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WikiUrlDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WikiUrlDto&&(identical(other.page, page) || other.page == page));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,page);
}

@override
String toString() {
    return 'WikiUrlDto(page: $page)';
}


}

/// @nodoc
abstract mixin class _$WikiUrlDtoCopyWith<$Res> implements $WikiUrlDtoCopyWith<$Res> {
  factory _$WikiUrlDtoCopyWith(_WikiUrlDto value, $Res Function(_WikiUrlDto) _then) = __$WikiUrlDtoCopyWithImpl;
@override @useResult
$Res call({
 String page
});




}
/// @nodoc
class __$WikiUrlDtoCopyWithImpl<$Res>
    implements _$WikiUrlDtoCopyWith<$Res> {
  __$WikiUrlDtoCopyWithImpl(this._self, this._then);

  final _WikiUrlDto _self;
  final $Res Function(_WikiUrlDto) _then;

/// Create a copy of WikiUrlDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_WikiUrlDto(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
