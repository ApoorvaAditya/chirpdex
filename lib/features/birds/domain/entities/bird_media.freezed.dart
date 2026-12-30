// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bird_media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BirdPhoto {

 HttpUrl get url;/// The photographer's credit as iNaturalist writes it.
 Credit get credit; Licence get licence;
/// Create a copy of BirdPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdPhotoCopyWith<BirdPhoto> get copyWith => _$BirdPhotoCopyWithImpl<BirdPhoto>(this as BirdPhoto, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BirdPhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdPhoto&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.licence, _this.licence) || other.licence == _this.licence));
}


@override
int get hashCode {
  final _this = this as BirdPhoto;
  return Object.hash(runtimeType,_this.url,_this.credit,_this.licence);
}

@override
String toString() {
  final _this = this as BirdPhoto;
  return 'BirdPhoto(url: ${_this.url}, credit: ${_this.credit}, licence: ${_this.licence})';
}


}

/// @nodoc
abstract mixin class $BirdPhotoCopyWith<$Res>  {
  factory $BirdPhotoCopyWith(BirdPhoto value, $Res Function(BirdPhoto) _then) = _$BirdPhotoCopyWithImpl;
@useResult
$Res call({
 HttpUrl url, Credit credit, Licence licence
});




}
/// @nodoc
class _$BirdPhotoCopyWithImpl<$Res>
    implements $BirdPhotoCopyWith<$Res> {
  _$BirdPhotoCopyWithImpl(this._self, this._then);

  final BirdPhoto _self;
  final $Res Function(BirdPhoto) _then;

/// Create a copy of BirdPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? credit = null,Object? licence = null,}) {
  return _then(BirdPhoto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as HttpUrl,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as Credit,licence: null == licence ? _self.licence : licence // ignore: cast_nullable_to_non_nullable
as Licence,
  ));
}

}


/// Adds pattern-matching-related methods to [BirdPhoto].
extension BirdPhotoPatterns on BirdPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BirdPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BirdPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BirdPhoto value)  $default,){
final _that = this;
switch (_that) {
case _BirdPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BirdPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _BirdPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HttpUrl url,  Credit credit,  Licence licence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BirdPhoto() when $default != null:
return $default(_that.url,_that.credit,_that.licence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HttpUrl url,  Credit credit,  Licence licence)  $default,) {final _that = this;
switch (_that) {
case _BirdPhoto():
return $default(_that.url,_that.credit,_that.licence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HttpUrl url,  Credit credit,  Licence licence)?  $default,) {final _that = this;
switch (_that) {
case _BirdPhoto() when $default != null:
return $default(_that.url,_that.credit,_that.licence);case _:
  return null;

}
}

}

/// @nodoc


class _BirdPhoto implements BirdPhoto {
  const _BirdPhoto({required this.url, required this.credit, required this.licence});
  

@override final  HttpUrl url;
/// The photographer's credit as iNaturalist writes it.
@override final  Credit credit;
@override final  Licence licence;

/// Create a copy of BirdPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BirdPhotoCopyWith<_BirdPhoto> get copyWith => __$BirdPhotoCopyWithImpl<_BirdPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BirdPhoto&&(identical(other.url, url) || other.url == url)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.licence, licence) || other.licence == licence));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url,credit,licence);
}

@override
String toString() {
    return 'BirdPhoto(url: $url, credit: $credit, licence: $licence)';
}


}

/// @nodoc
abstract mixin class _$BirdPhotoCopyWith<$Res> implements $BirdPhotoCopyWith<$Res> {
  factory _$BirdPhotoCopyWith(_BirdPhoto value, $Res Function(_BirdPhoto) _then) = __$BirdPhotoCopyWithImpl;
@override @useResult
$Res call({
 HttpUrl url, Credit credit, Licence licence
});




}
/// @nodoc
class __$BirdPhotoCopyWithImpl<$Res>
    implements _$BirdPhotoCopyWith<$Res> {
  __$BirdPhotoCopyWithImpl(this._self, this._then);

  final _BirdPhoto _self;
  final $Res Function(_BirdPhoto) _then;

/// Create a copy of BirdPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? credit = null,Object? licence = null,}) {
  return _then(_BirdPhoto(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as HttpUrl,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as Credit,licence: null == licence ? _self.licence : licence // ignore: cast_nullable_to_non_nullable
as Licence,
  ));
}


}

/// @nodoc
mixin _$BirdSummary {

 SummaryText get text; HttpUrl get article;
/// Create a copy of BirdSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdSummaryCopyWith<BirdSummary> get copyWith => _$BirdSummaryCopyWithImpl<BirdSummary>(this as BirdSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BirdSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdSummary&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.article, _this.article) || other.article == _this.article));
}


@override
int get hashCode {
  final _this = this as BirdSummary;
  return Object.hash(runtimeType,_this.text,_this.article);
}

@override
String toString() {
  final _this = this as BirdSummary;
  return 'BirdSummary(text: ${_this.text}, article: ${_this.article})';
}


}

/// @nodoc
abstract mixin class $BirdSummaryCopyWith<$Res>  {
  factory $BirdSummaryCopyWith(BirdSummary value, $Res Function(BirdSummary) _then) = _$BirdSummaryCopyWithImpl;
@useResult
$Res call({
 SummaryText text, HttpUrl article
});




}
/// @nodoc
class _$BirdSummaryCopyWithImpl<$Res>
    implements $BirdSummaryCopyWith<$Res> {
  _$BirdSummaryCopyWithImpl(this._self, this._then);

  final BirdSummary _self;
  final $Res Function(BirdSummary) _then;

/// Create a copy of BirdSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? article = null,}) {
  return _then(BirdSummary(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as SummaryText,article: null == article ? _self.article : article // ignore: cast_nullable_to_non_nullable
as HttpUrl,
  ));
}

}


/// Adds pattern-matching-related methods to [BirdSummary].
extension BirdSummaryPatterns on BirdSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BirdSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BirdSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BirdSummary value)  $default,){
final _that = this;
switch (_that) {
case _BirdSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BirdSummary value)?  $default,){
final _that = this;
switch (_that) {
case _BirdSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SummaryText text,  HttpUrl article)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BirdSummary() when $default != null:
return $default(_that.text,_that.article);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SummaryText text,  HttpUrl article)  $default,) {final _that = this;
switch (_that) {
case _BirdSummary():
return $default(_that.text,_that.article);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SummaryText text,  HttpUrl article)?  $default,) {final _that = this;
switch (_that) {
case _BirdSummary() when $default != null:
return $default(_that.text,_that.article);case _:
  return null;

}
}

}

/// @nodoc


class _BirdSummary implements BirdSummary {
  const _BirdSummary({required this.text, required this.article});
  

@override final  SummaryText text;
@override final  HttpUrl article;

/// Create a copy of BirdSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BirdSummaryCopyWith<_BirdSummary> get copyWith => __$BirdSummaryCopyWithImpl<_BirdSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BirdSummary&&(identical(other.text, text) || other.text == text)&&(identical(other.article, article) || other.article == article));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,article);
}

@override
String toString() {
    return 'BirdSummary(text: $text, article: $article)';
}


}

/// @nodoc
abstract mixin class _$BirdSummaryCopyWith<$Res> implements $BirdSummaryCopyWith<$Res> {
  factory _$BirdSummaryCopyWith(_BirdSummary value, $Res Function(_BirdSummary) _then) = __$BirdSummaryCopyWithImpl;
@override @useResult
$Res call({
 SummaryText text, HttpUrl article
});




}
/// @nodoc
class __$BirdSummaryCopyWithImpl<$Res>
    implements _$BirdSummaryCopyWith<$Res> {
  __$BirdSummaryCopyWithImpl(this._self, this._then);

  final _BirdSummary _self;
  final $Res Function(_BirdSummary) _then;

/// Create a copy of BirdSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? article = null,}) {
  return _then(_BirdSummary(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as SummaryText,article: null == article ? _self.article : article // ignore: cast_nullable_to_non_nullable
as HttpUrl,
  ));
}


}

/// @nodoc
mixin _$SummaryText {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as SummaryText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SummaryText&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as SummaryText;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as SummaryText;
  return 'SummaryText(value: ${_this.value})';
}


}





/// @nodoc


class _SummaryText extends SummaryText {
  const _SummaryText(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummaryText&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'SummaryText._internal(value: $value)';
}


}




// dart format on
