// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bird_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BirdEvent {

 DexNumber get dex;
/// Create a copy of BirdEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdEventCopyWith<BirdEvent> get copyWith => _$BirdEventCopyWithImpl<BirdEvent>(this as BirdEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BirdEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdEvent&&(identical(other.dex, _this.dex) || other.dex == _this.dex));
}


@override
int get hashCode {
  final _this = this as BirdEvent;
  return Object.hash(runtimeType,_this.dex);
}

@override
String toString() {
  final _this = this as BirdEvent;
  return 'BirdEvent(dex: ${_this.dex})';
}


}

/// @nodoc
abstract mixin class $BirdEventCopyWith<$Res>  {
  factory $BirdEventCopyWith(BirdEvent value, $Res Function(BirdEvent) _then) = _$BirdEventCopyWithImpl;
@useResult
$Res call({
 DexNumber dex
});




}
/// @nodoc
class _$BirdEventCopyWithImpl<$Res>
    implements $BirdEventCopyWith<$Res> {
  _$BirdEventCopyWithImpl(this._self, this._then);

  final BirdEvent _self;
  final $Res Function(BirdEvent) _then;

/// Create a copy of BirdEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dex = null,}) {
  return _then(BirdEvent.started(
null == dex ? _self.dex : dex // ignore: cast_nullable_to_non_nullable
as DexNumber,
  ));
}

}


/// Adds pattern-matching-related methods to [BirdEvent].
extension BirdEventPatterns on BirdEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BirdStarted value)?  started,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BirdStarted() when started != null:
return started(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BirdStarted value)  started,}){
final _that = this;
switch (_that) {
case BirdStarted():
return started(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BirdStarted value)?  started,}){
final _that = this;
switch (_that) {
case BirdStarted() when started != null:
return started(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DexNumber dex)?  started,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BirdStarted() when started != null:
return started(_that.dex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DexNumber dex)  started,}) {final _that = this;
switch (_that) {
case BirdStarted():
return started(_that.dex);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DexNumber dex)?  started,}) {final _that = this;
switch (_that) {
case BirdStarted() when started != null:
return started(_that.dex);case _:
  return null;

}
}

}

/// @nodoc


class BirdStarted implements BirdEvent {
  const BirdStarted(this.dex);
  

@override final  DexNumber dex;

/// Create a copy of BirdEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdStartedCopyWith<BirdStarted> get copyWith => _$BirdStartedCopyWithImpl<BirdStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdStarted&&(identical(other.dex, dex) || other.dex == dex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dex);
}

@override
String toString() {
    return 'BirdEvent.started(dex: $dex)';
}


}

/// @nodoc
abstract mixin class $BirdStartedCopyWith<$Res> implements $BirdEventCopyWith<$Res> {
  factory $BirdStartedCopyWith(BirdStarted value, $Res Function(BirdStarted) _then) = _$BirdStartedCopyWithImpl;
@override @useResult
$Res call({
 DexNumber dex
});




}
/// @nodoc
class _$BirdStartedCopyWithImpl<$Res>
    implements $BirdStartedCopyWith<$Res> {
  _$BirdStartedCopyWithImpl(this._self, this._then);

  final BirdStarted _self;
  final $Res Function(BirdStarted) _then;

/// Create a copy of BirdEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dex = null,}) {
  return _then(BirdStarted(
null == dex ? _self.dex : dex // ignore: cast_nullable_to_non_nullable
as DexNumber,
  ));
}


}

/// @nodoc
mixin _$MediaSection<T> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaSection<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MediaSection<$T>()';
}


}

/// @nodoc
class $MediaSectionCopyWith<T,$Res>  {
$MediaSectionCopyWith(MediaSection<T> _, $Res Function(MediaSection<T>) __);
}


/// Adds pattern-matching-related methods to [MediaSection].
extension MediaSectionPatterns<T> on MediaSection<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MediaLoading<T> value)?  loading,TResult Function( MediaLoaded<T> value)?  loaded,TResult Function( MediaFailed<T> value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MediaLoading() when loading != null:
return loading(_that);case MediaLoaded() when loaded != null:
return loaded(_that);case MediaFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MediaLoading<T> value)  loading,required TResult Function( MediaLoaded<T> value)  loaded,required TResult Function( MediaFailed<T> value)  failed,}){
final _that = this;
switch (_that) {
case MediaLoading():
return loading(_that);case MediaLoaded():
return loaded(_that);case MediaFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MediaLoading<T> value)?  loading,TResult? Function( MediaLoaded<T> value)?  loaded,TResult? Function( MediaFailed<T> value)?  failed,}){
final _that = this;
switch (_that) {
case MediaLoading() when loading != null:
return loading(_that);case MediaLoaded() when loaded != null:
return loaded(_that);case MediaFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( T value)?  loaded,TResult Function( MediaFailure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MediaLoading() when loading != null:
return loading();case MediaLoaded() when loaded != null:
return loaded(_that.value);case MediaFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( T value)  loaded,required TResult Function( MediaFailure failure)  failed,}) {final _that = this;
switch (_that) {
case MediaLoading():
return loading();case MediaLoaded():
return loaded(_that.value);case MediaFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( T value)?  loaded,TResult? Function( MediaFailure failure)?  failed,}) {final _that = this;
switch (_that) {
case MediaLoading() when loading != null:
return loading();case MediaLoaded() when loaded != null:
return loaded(_that.value);case MediaFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class MediaLoading<T> implements MediaSection<T> {
  const MediaLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MediaSection<$T>.loading()';
}


}




/// @nodoc


class MediaLoaded<T> implements MediaSection<T> {
  const MediaLoaded(this.value);
  

 final  T value;

/// Create a copy of MediaSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaLoadedCopyWith<T, MediaLoaded<T>> get copyWith => _$MediaLoadedCopyWithImpl<T, MediaLoaded<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaLoaded<T>&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'MediaSection<$T>.loaded(value: $value)';
}


}

/// @nodoc
abstract mixin class $MediaLoadedCopyWith<T,$Res> implements $MediaSectionCopyWith<T, $Res> {
  factory $MediaLoadedCopyWith(MediaLoaded<T> value, $Res Function(MediaLoaded<T>) _then) = _$MediaLoadedCopyWithImpl;
@useResult
$Res call({
 T value
});




}
/// @nodoc
class _$MediaLoadedCopyWithImpl<T,$Res>
    implements $MediaLoadedCopyWith<T, $Res> {
  _$MediaLoadedCopyWithImpl(this._self, this._then);

  final MediaLoaded<T> _self;
  final $Res Function(MediaLoaded<T>) _then;

/// Create a copy of MediaSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(MediaLoaded<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class MediaFailed<T> implements MediaSection<T> {
  const MediaFailed(this.failure);
  

 final  MediaFailure failure;

/// Create a copy of MediaSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaFailedCopyWith<T, MediaFailed<T>> get copyWith => _$MediaFailedCopyWithImpl<T, MediaFailed<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaFailed<T>&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'MediaSection<$T>.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MediaFailedCopyWith<T,$Res> implements $MediaSectionCopyWith<T, $Res> {
  factory $MediaFailedCopyWith(MediaFailed<T> value, $Res Function(MediaFailed<T>) _then) = _$MediaFailedCopyWithImpl;
@useResult
$Res call({
 MediaFailure failure
});


$MediaFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MediaFailedCopyWithImpl<T,$Res>
    implements $MediaFailedCopyWith<T, $Res> {
  _$MediaFailedCopyWithImpl(this._self, this._then);

  final MediaFailed<T> _self;
  final $Res Function(MediaFailed<T>) _then;

/// Create a copy of MediaSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(MediaFailed<T>(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as MediaFailure,
  ));
}

/// Create a copy of MediaSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaFailureCopyWith<$Res> get failure {
  
  return $MediaFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$BirdPage {

 Species get bird;/// Best rated first; possibly none.
 MediaSection<List<Recording>> get recordings; MediaSection<Option<BirdPhoto>> get photo; MediaSection<Option<BirdSummary>> get summary;
/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdPageCopyWith<BirdPage> get copyWith => _$BirdPageCopyWithImpl<BirdPage>(this as BirdPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BirdPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdPage&&(identical(other.bird, _this.bird) || other.bird == _this.bird)&&(identical(other.recordings, _this.recordings) || other.recordings == _this.recordings)&&(identical(other.photo, _this.photo) || other.photo == _this.photo)&&(identical(other.summary, _this.summary) || other.summary == _this.summary));
}


@override
int get hashCode {
  final _this = this as BirdPage;
  return Object.hash(runtimeType,_this.bird,_this.recordings,_this.photo,_this.summary);
}

@override
String toString() {
  final _this = this as BirdPage;
  return 'BirdPage(bird: ${_this.bird}, recordings: ${_this.recordings}, photo: ${_this.photo}, summary: ${_this.summary})';
}


}

/// @nodoc
abstract mixin class $BirdPageCopyWith<$Res>  {
  factory $BirdPageCopyWith(BirdPage value, $Res Function(BirdPage) _then) = _$BirdPageCopyWithImpl;
@useResult
$Res call({
 Species bird, MediaSection<List<Recording>> recordings, MediaSection<Option<BirdPhoto>> photo, MediaSection<Option<BirdSummary>> summary
});


$SpeciesCopyWith<$Res> get bird;$MediaSectionCopyWith<List<Recording>, $Res> get recordings;$MediaSectionCopyWith<Option<BirdPhoto>, $Res> get photo;$MediaSectionCopyWith<Option<BirdSummary>, $Res> get summary;

}
/// @nodoc
class _$BirdPageCopyWithImpl<$Res>
    implements $BirdPageCopyWith<$Res> {
  _$BirdPageCopyWithImpl(this._self, this._then);

  final BirdPage _self;
  final $Res Function(BirdPage) _then;

/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bird = null,Object? recordings = null,Object? photo = null,Object? summary = null,}) {
  return _then(BirdPage(
bird: null == bird ? _self.bird : bird // ignore: cast_nullable_to_non_nullable
as Species,recordings: null == recordings ? _self.recordings : recordings // ignore: cast_nullable_to_non_nullable
as MediaSection<List<Recording>>,photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as MediaSection<Option<BirdPhoto>>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as MediaSection<Option<BirdSummary>>,
  ));
}
/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesCopyWith<$Res> get bird {
  
  return $SpeciesCopyWith<$Res>(_self.bird, (value) {
    return _then(_self.copyWith(bird: value));
  });
}/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSectionCopyWith<List<Recording>, $Res> get recordings {
  
  return $MediaSectionCopyWith<List<Recording>, $Res>(_self.recordings, (value) {
    return _then(_self.copyWith(recordings: value));
  });
}/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSectionCopyWith<Option<BirdPhoto>, $Res> get photo {
  
  return $MediaSectionCopyWith<Option<BirdPhoto>, $Res>(_self.photo, (value) {
    return _then(_self.copyWith(photo: value));
  });
}/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSectionCopyWith<Option<BirdSummary>, $Res> get summary {
  
  return $MediaSectionCopyWith<Option<BirdSummary>, $Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [BirdPage].
extension BirdPagePatterns on BirdPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BirdPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BirdPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BirdPage value)  $default,){
final _that = this;
switch (_that) {
case _BirdPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BirdPage value)?  $default,){
final _that = this;
switch (_that) {
case _BirdPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Species bird,  MediaSection<List<Recording>> recordings,  MediaSection<Option<BirdPhoto>> photo,  MediaSection<Option<BirdSummary>> summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BirdPage() when $default != null:
return $default(_that.bird,_that.recordings,_that.photo,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Species bird,  MediaSection<List<Recording>> recordings,  MediaSection<Option<BirdPhoto>> photo,  MediaSection<Option<BirdSummary>> summary)  $default,) {final _that = this;
switch (_that) {
case _BirdPage():
return $default(_that.bird,_that.recordings,_that.photo,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Species bird,  MediaSection<List<Recording>> recordings,  MediaSection<Option<BirdPhoto>> photo,  MediaSection<Option<BirdSummary>> summary)?  $default,) {final _that = this;
switch (_that) {
case _BirdPage() when $default != null:
return $default(_that.bird,_that.recordings,_that.photo,_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class _BirdPage implements BirdPage {
  const _BirdPage({required this.bird, required this.recordings, required this.photo, required this.summary});
  

@override final  Species bird;
/// Best rated first; possibly none.
@override final  MediaSection<List<Recording>> recordings;
@override final  MediaSection<Option<BirdPhoto>> photo;
@override final  MediaSection<Option<BirdSummary>> summary;

/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BirdPageCopyWith<_BirdPage> get copyWith => __$BirdPageCopyWithImpl<_BirdPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BirdPage&&(identical(other.bird, bird) || other.bird == bird)&&(identical(other.recordings, recordings) || other.recordings == recordings)&&(identical(other.photo, photo) || other.photo == photo)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bird,recordings,photo,summary);
}

@override
String toString() {
    return 'BirdPage(bird: $bird, recordings: $recordings, photo: $photo, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$BirdPageCopyWith<$Res> implements $BirdPageCopyWith<$Res> {
  factory _$BirdPageCopyWith(_BirdPage value, $Res Function(_BirdPage) _then) = __$BirdPageCopyWithImpl;
@override @useResult
$Res call({
 Species bird, MediaSection<List<Recording>> recordings, MediaSection<Option<BirdPhoto>> photo, MediaSection<Option<BirdSummary>> summary
});


@override $SpeciesCopyWith<$Res> get bird;@override $MediaSectionCopyWith<List<Recording>, $Res> get recordings;@override $MediaSectionCopyWith<Option<BirdPhoto>, $Res> get photo;@override $MediaSectionCopyWith<Option<BirdSummary>, $Res> get summary;

}
/// @nodoc
class __$BirdPageCopyWithImpl<$Res>
    implements _$BirdPageCopyWith<$Res> {
  __$BirdPageCopyWithImpl(this._self, this._then);

  final _BirdPage _self;
  final $Res Function(_BirdPage) _then;

/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bird = null,Object? recordings = null,Object? photo = null,Object? summary = null,}) {
  return _then(_BirdPage(
bird: null == bird ? _self.bird : bird // ignore: cast_nullable_to_non_nullable
as Species,recordings: null == recordings ? _self.recordings : recordings // ignore: cast_nullable_to_non_nullable
as MediaSection<List<Recording>>,photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as MediaSection<Option<BirdPhoto>>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as MediaSection<Option<BirdSummary>>,
  ));
}

/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesCopyWith<$Res> get bird {
  
  return $SpeciesCopyWith<$Res>(_self.bird, (value) {
    return _then(_self.copyWith(bird: value));
  });
}/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSectionCopyWith<List<Recording>, $Res> get recordings {
  
  return $MediaSectionCopyWith<List<Recording>, $Res>(_self.recordings, (value) {
    return _then(_self.copyWith(recordings: value));
  });
}/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSectionCopyWith<Option<BirdPhoto>, $Res> get photo {
  
  return $MediaSectionCopyWith<Option<BirdPhoto>, $Res>(_self.photo, (value) {
    return _then(_self.copyWith(photo: value));
  });
}/// Create a copy of BirdPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaSectionCopyWith<Option<BirdSummary>, $Res> get summary {
  
  return $MediaSectionCopyWith<Option<BirdSummary>, $Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc
mixin _$BirdState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BirdState()';
}


}

/// @nodoc
class $BirdStateCopyWith<$Res>  {
$BirdStateCopyWith(BirdState _, $Res Function(BirdState) __);
}


/// Adds pattern-matching-related methods to [BirdState].
extension BirdStatePatterns on BirdState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BirdInitial value)?  initial,TResult Function( BirdLoading value)?  loading,TResult Function( BirdNotFound value)?  notFound,TResult Function( BirdFailed value)?  failed,TResult Function( BirdReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BirdInitial() when initial != null:
return initial(_that);case BirdLoading() when loading != null:
return loading(_that);case BirdNotFound() when notFound != null:
return notFound(_that);case BirdFailed() when failed != null:
return failed(_that);case BirdReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BirdInitial value)  initial,required TResult Function( BirdLoading value)  loading,required TResult Function( BirdNotFound value)  notFound,required TResult Function( BirdFailed value)  failed,required TResult Function( BirdReady value)  ready,}){
final _that = this;
switch (_that) {
case BirdInitial():
return initial(_that);case BirdLoading():
return loading(_that);case BirdNotFound():
return notFound(_that);case BirdFailed():
return failed(_that);case BirdReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BirdInitial value)?  initial,TResult? Function( BirdLoading value)?  loading,TResult? Function( BirdNotFound value)?  notFound,TResult? Function( BirdFailed value)?  failed,TResult? Function( BirdReady value)?  ready,}){
final _that = this;
switch (_that) {
case BirdInitial() when initial != null:
return initial(_that);case BirdLoading() when loading != null:
return loading(_that);case BirdNotFound() when notFound != null:
return notFound(_that);case BirdFailed() when failed != null:
return failed(_that);case BirdReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  notFound,TResult Function( CatalogFailure failure)?  failed,TResult Function( BirdPage page)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BirdInitial() when initial != null:
return initial();case BirdLoading() when loading != null:
return loading();case BirdNotFound() when notFound != null:
return notFound();case BirdFailed() when failed != null:
return failed(_that.failure);case BirdReady() when ready != null:
return ready(_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  notFound,required TResult Function( CatalogFailure failure)  failed,required TResult Function( BirdPage page)  ready,}) {final _that = this;
switch (_that) {
case BirdInitial():
return initial();case BirdLoading():
return loading();case BirdNotFound():
return notFound();case BirdFailed():
return failed(_that.failure);case BirdReady():
return ready(_that.page);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  notFound,TResult? Function( CatalogFailure failure)?  failed,TResult? Function( BirdPage page)?  ready,}) {final _that = this;
switch (_that) {
case BirdInitial() when initial != null:
return initial();case BirdLoading() when loading != null:
return loading();case BirdNotFound() when notFound != null:
return notFound();case BirdFailed() when failed != null:
return failed(_that.failure);case BirdReady() when ready != null:
return ready(_that.page);case _:
  return null;

}
}

}

/// @nodoc


class BirdInitial implements BirdState {
  const BirdInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BirdState.initial()';
}


}




/// @nodoc


class BirdLoading implements BirdState {
  const BirdLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BirdState.loading()';
}


}




/// @nodoc


class BirdNotFound implements BirdState {
  const BirdNotFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BirdState.notFound()';
}


}




/// @nodoc


class BirdFailed implements BirdState {
  const BirdFailed(this.failure);
  

 final  CatalogFailure failure;

/// Create a copy of BirdState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdFailedCopyWith<BirdFailed> get copyWith => _$BirdFailedCopyWithImpl<BirdFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'BirdState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $BirdFailedCopyWith<$Res> implements $BirdStateCopyWith<$Res> {
  factory $BirdFailedCopyWith(BirdFailed value, $Res Function(BirdFailed) _then) = _$BirdFailedCopyWithImpl;
@useResult
$Res call({
 CatalogFailure failure
});


$CatalogFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$BirdFailedCopyWithImpl<$Res>
    implements $BirdFailedCopyWith<$Res> {
  _$BirdFailedCopyWithImpl(this._self, this._then);

  final BirdFailed _self;
  final $Res Function(BirdFailed) _then;

/// Create a copy of BirdState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(BirdFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CatalogFailure,
  ));
}

/// Create a copy of BirdState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFailureCopyWith<$Res> get failure {
  
  return $CatalogFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class BirdReady implements BirdState {
  const BirdReady(this.page);
  

 final  BirdPage page;

/// Create a copy of BirdState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirdReadyCopyWith<BirdReady> get copyWith => _$BirdReadyCopyWithImpl<BirdReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BirdReady&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page);
}

@override
String toString() {
    return 'BirdState.ready(page: $page)';
}


}

/// @nodoc
abstract mixin class $BirdReadyCopyWith<$Res> implements $BirdStateCopyWith<$Res> {
  factory $BirdReadyCopyWith(BirdReady value, $Res Function(BirdReady) _then) = _$BirdReadyCopyWithImpl;
@useResult
$Res call({
 BirdPage page
});


$BirdPageCopyWith<$Res> get page;

}
/// @nodoc
class _$BirdReadyCopyWithImpl<$Res>
    implements $BirdReadyCopyWith<$Res> {
  _$BirdReadyCopyWithImpl(this._self, this._then);

  final BirdReady _self;
  final $Res Function(BirdReady) _then;

/// Create a copy of BirdState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(BirdReady(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as BirdPage,
  ));
}

/// Create a copy of BirdState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BirdPageCopyWith<$Res> get page {
  
  return $BirdPageCopyWith<$Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

// dart format on
