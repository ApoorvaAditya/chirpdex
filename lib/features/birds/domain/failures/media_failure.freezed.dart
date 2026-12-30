// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MediaFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MediaFailure()';
}


}

/// @nodoc
class $MediaFailureCopyWith<$Res>  {
$MediaFailureCopyWith(MediaFailure _, $Res Function(MediaFailure) __);
}


/// Adds pattern-matching-related methods to [MediaFailure].
extension MediaFailurePatterns on MediaFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MediaNetworkFailure value)?  network,TResult Function( MediaNeedsKey value)?  needsKey,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MediaNetworkFailure() when network != null:
return network(_that);case MediaNeedsKey() when needsKey != null:
return needsKey(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MediaNetworkFailure value)  network,required TResult Function( MediaNeedsKey value)  needsKey,}){
final _that = this;
switch (_that) {
case MediaNetworkFailure():
return network(_that);case MediaNeedsKey():
return needsKey(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MediaNetworkFailure value)?  network,TResult? Function( MediaNeedsKey value)?  needsKey,}){
final _that = this;
switch (_that) {
case MediaNetworkFailure() when network != null:
return network(_that);case MediaNeedsKey() when needsKey != null:
return needsKey(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( NetworkFailure failure)?  network,TResult Function()?  needsKey,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MediaNetworkFailure() when network != null:
return network(_that.failure);case MediaNeedsKey() when needsKey != null:
return needsKey();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( NetworkFailure failure)  network,required TResult Function()  needsKey,}) {final _that = this;
switch (_that) {
case MediaNetworkFailure():
return network(_that.failure);case MediaNeedsKey():
return needsKey();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( NetworkFailure failure)?  network,TResult? Function()?  needsKey,}) {final _that = this;
switch (_that) {
case MediaNetworkFailure() when network != null:
return network(_that.failure);case MediaNeedsKey() when needsKey != null:
return needsKey();case _:
  return null;

}
}

}

/// @nodoc


class MediaNetworkFailure implements MediaFailure {
  const MediaNetworkFailure(this.failure);
  

 final  NetworkFailure failure;

/// Create a copy of MediaFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MediaNetworkFailureCopyWith<MediaNetworkFailure> get copyWith => _$MediaNetworkFailureCopyWithImpl<MediaNetworkFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaNetworkFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'MediaFailure.network(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MediaNetworkFailureCopyWith<$Res> implements $MediaFailureCopyWith<$Res> {
  factory $MediaNetworkFailureCopyWith(MediaNetworkFailure value, $Res Function(MediaNetworkFailure) _then) = _$MediaNetworkFailureCopyWithImpl;
@useResult
$Res call({
 NetworkFailure failure
});


$NetworkFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MediaNetworkFailureCopyWithImpl<$Res>
    implements $MediaNetworkFailureCopyWith<$Res> {
  _$MediaNetworkFailureCopyWithImpl(this._self, this._then);

  final MediaNetworkFailure _self;
  final $Res Function(MediaNetworkFailure) _then;

/// Create a copy of MediaFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(MediaNetworkFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkFailure,
  ));
}

/// Create a copy of MediaFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkFailureCopyWith<$Res> get failure {
  
  return $NetworkFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class MediaNeedsKey implements MediaFailure {
  const MediaNeedsKey();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MediaNeedsKey);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MediaFailure.needsKey()';
}


}




// dart format on
