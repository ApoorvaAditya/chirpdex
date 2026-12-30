// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent()';
}


}

/// @nodoc
class $CatalogEventCopyWith<$Res>  {
$CatalogEventCopyWith(CatalogEvent _, $Res Function(CatalogEvent) __);
}


/// Adds pattern-matching-related methods to [CatalogEvent].
extension CatalogEventPatterns on CatalogEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CatalogStarted value)?  started,TResult Function( CatalogQueryChanged value)?  queryChanged,TResult Function( CatalogModeChanged value)?  modeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started(_that);case CatalogQueryChanged() when queryChanged != null:
return queryChanged(_that);case CatalogModeChanged() when modeChanged != null:
return modeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CatalogStarted value)  started,required TResult Function( CatalogQueryChanged value)  queryChanged,required TResult Function( CatalogModeChanged value)  modeChanged,}){
final _that = this;
switch (_that) {
case CatalogStarted():
return started(_that);case CatalogQueryChanged():
return queryChanged(_that);case CatalogModeChanged():
return modeChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CatalogStarted value)?  started,TResult? Function( CatalogQueryChanged value)?  queryChanged,TResult? Function( CatalogModeChanged value)?  modeChanged,}){
final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started(_that);case CatalogQueryChanged() when queryChanged != null:
return queryChanged(_that);case CatalogModeChanged() when modeChanged != null:
return modeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String text)?  queryChanged,TResult Function( BrowseMode mode)?  modeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started();case CatalogQueryChanged() when queryChanged != null:
return queryChanged(_that.text);case CatalogModeChanged() when modeChanged != null:
return modeChanged(_that.mode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String text)  queryChanged,required TResult Function( BrowseMode mode)  modeChanged,}) {final _that = this;
switch (_that) {
case CatalogStarted():
return started();case CatalogQueryChanged():
return queryChanged(_that.text);case CatalogModeChanged():
return modeChanged(_that.mode);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String text)?  queryChanged,TResult? Function( BrowseMode mode)?  modeChanged,}) {final _that = this;
switch (_that) {
case CatalogStarted() when started != null:
return started();case CatalogQueryChanged() when queryChanged != null:
return queryChanged(_that.text);case CatalogModeChanged() when modeChanged != null:
return modeChanged(_that.mode);case _:
  return null;

}
}

}

/// @nodoc


class CatalogStarted implements CatalogEvent {
  const CatalogStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogEvent.started()';
}


}




/// @nodoc


class CatalogQueryChanged implements CatalogEvent {
  const CatalogQueryChanged(this.text);
  

 final  String text;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogQueryChangedCopyWith<CatalogQueryChanged> get copyWith => _$CatalogQueryChangedCopyWithImpl<CatalogQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogQueryChanged&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'CatalogEvent.queryChanged(text: $text)';
}


}

/// @nodoc
abstract mixin class $CatalogQueryChangedCopyWith<$Res> implements $CatalogEventCopyWith<$Res> {
  factory $CatalogQueryChangedCopyWith(CatalogQueryChanged value, $Res Function(CatalogQueryChanged) _then) = _$CatalogQueryChangedCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$CatalogQueryChangedCopyWithImpl<$Res>
    implements $CatalogQueryChangedCopyWith<$Res> {
  _$CatalogQueryChangedCopyWithImpl(this._self, this._then);

  final CatalogQueryChanged _self;
  final $Res Function(CatalogQueryChanged) _then;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(CatalogQueryChanged(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CatalogModeChanged implements CatalogEvent {
  const CatalogModeChanged(this.mode);
  

 final  BrowseMode mode;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogModeChangedCopyWith<CatalogModeChanged> get copyWith => _$CatalogModeChangedCopyWithImpl<CatalogModeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogModeChanged&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode);
}

@override
String toString() {
    return 'CatalogEvent.modeChanged(mode: $mode)';
}


}

/// @nodoc
abstract mixin class $CatalogModeChangedCopyWith<$Res> implements $CatalogEventCopyWith<$Res> {
  factory $CatalogModeChangedCopyWith(CatalogModeChanged value, $Res Function(CatalogModeChanged) _then) = _$CatalogModeChangedCopyWithImpl;
@useResult
$Res call({
 BrowseMode mode
});




}
/// @nodoc
class _$CatalogModeChangedCopyWithImpl<$Res>
    implements $CatalogModeChangedCopyWith<$Res> {
  _$CatalogModeChangedCopyWithImpl(this._self, this._then);

  final CatalogModeChanged _self;
  final $Res Function(CatalogModeChanged) _then;

/// Create a copy of CatalogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(CatalogModeChanged(
null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as BrowseMode,
  ));
}


}

/// @nodoc
mixin _$CatalogState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogState()';
}


}

/// @nodoc
class $CatalogStateCopyWith<$Res>  {
$CatalogStateCopyWith(CatalogState _, $Res Function(CatalogState) __);
}


/// Adds pattern-matching-related methods to [CatalogState].
extension CatalogStatePatterns on CatalogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CatalogInitial value)?  initial,TResult Function( CatalogLoading value)?  loading,TResult Function( CatalogFailed value)?  failed,TResult Function( CatalogReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CatalogInitial() when initial != null:
return initial(_that);case CatalogLoading() when loading != null:
return loading(_that);case CatalogFailed() when failed != null:
return failed(_that);case CatalogReady() when ready != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CatalogInitial value)  initial,required TResult Function( CatalogLoading value)  loading,required TResult Function( CatalogFailed value)  failed,required TResult Function( CatalogReady value)  ready,}){
final _that = this;
switch (_that) {
case CatalogInitial():
return initial(_that);case CatalogLoading():
return loading(_that);case CatalogFailed():
return failed(_that);case CatalogReady():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CatalogInitial value)?  initial,TResult? Function( CatalogLoading value)?  loading,TResult? Function( CatalogFailed value)?  failed,TResult? Function( CatalogReady value)?  ready,}){
final _that = this;
switch (_that) {
case CatalogInitial() when initial != null:
return initial(_that);case CatalogLoading() when loading != null:
return loading(_that);case CatalogFailed() when failed != null:
return failed(_that);case CatalogReady() when ready != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CatalogFailure failure)?  failed,TResult Function( Catalog catalog,  SearchText query,  String typed,  BrowseMode mode)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CatalogInitial() when initial != null:
return initial();case CatalogLoading() when loading != null:
return loading();case CatalogFailed() when failed != null:
return failed(_that.failure);case CatalogReady() when ready != null:
return ready(_that.catalog,_that.query,_that.typed,_that.mode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CatalogFailure failure)  failed,required TResult Function( Catalog catalog,  SearchText query,  String typed,  BrowseMode mode)  ready,}) {final _that = this;
switch (_that) {
case CatalogInitial():
return initial();case CatalogLoading():
return loading();case CatalogFailed():
return failed(_that.failure);case CatalogReady():
return ready(_that.catalog,_that.query,_that.typed,_that.mode);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CatalogFailure failure)?  failed,TResult? Function( Catalog catalog,  SearchText query,  String typed,  BrowseMode mode)?  ready,}) {final _that = this;
switch (_that) {
case CatalogInitial() when initial != null:
return initial();case CatalogLoading() when loading != null:
return loading();case CatalogFailed() when failed != null:
return failed(_that.failure);case CatalogReady() when ready != null:
return ready(_that.catalog,_that.query,_that.typed,_that.mode);case _:
  return null;

}
}

}

/// @nodoc


class CatalogInitial implements CatalogState {
  const CatalogInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogState.initial()';
}


}




/// @nodoc


class CatalogLoading implements CatalogState {
  const CatalogLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogState.loading()';
}


}




/// @nodoc


class CatalogFailed implements CatalogState {
  const CatalogFailed(this.failure);
  

 final  CatalogFailure failure;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFailedCopyWith<CatalogFailed> get copyWith => _$CatalogFailedCopyWithImpl<CatalogFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CatalogState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CatalogFailedCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory $CatalogFailedCopyWith(CatalogFailed value, $Res Function(CatalogFailed) _then) = _$CatalogFailedCopyWithImpl;
@useResult
$Res call({
 CatalogFailure failure
});


$CatalogFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CatalogFailedCopyWithImpl<$Res>
    implements $CatalogFailedCopyWith<$Res> {
  _$CatalogFailedCopyWithImpl(this._self, this._then);

  final CatalogFailed _self;
  final $Res Function(CatalogFailed) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CatalogFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CatalogFailure,
  ));
}

/// Create a copy of CatalogState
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


class CatalogReady implements CatalogState {
  const CatalogReady({required this.catalog, required this.query, required this.typed, required this.mode});
  

 final  Catalog catalog;
 final  SearchText query;
 final  String typed;
 final  BrowseMode mode;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogReadyCopyWith<CatalogReady> get copyWith => _$CatalogReadyCopyWithImpl<CatalogReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogReady&&(identical(other.catalog, catalog) || other.catalog == catalog)&&(identical(other.query, query) || other.query == query)&&(identical(other.typed, typed) || other.typed == typed)&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,catalog,query,typed,mode);
}

@override
String toString() {
    return 'CatalogState.ready(catalog: $catalog, query: $query, typed: $typed, mode: $mode)';
}


}

/// @nodoc
abstract mixin class $CatalogReadyCopyWith<$Res> implements $CatalogStateCopyWith<$Res> {
  factory $CatalogReadyCopyWith(CatalogReady value, $Res Function(CatalogReady) _then) = _$CatalogReadyCopyWithImpl;
@useResult
$Res call({
 Catalog catalog, SearchText query, String typed, BrowseMode mode
});




}
/// @nodoc
class _$CatalogReadyCopyWithImpl<$Res>
    implements $CatalogReadyCopyWith<$Res> {
  _$CatalogReadyCopyWithImpl(this._self, this._then);

  final CatalogReady _self;
  final $Res Function(CatalogReady) _then;

/// Create a copy of CatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? catalog = null,Object? query = null,Object? typed = null,Object? mode = null,}) {
  return _then(CatalogReady(
catalog: null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as Catalog,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as SearchText,typed: null == typed ? _self.typed : typed // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as BrowseMode,
  ));
}


}

// dart format on
