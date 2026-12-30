// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogFailure()';
}


}

/// @nodoc
class $CatalogFailureCopyWith<$Res>  {
$CatalogFailureCopyWith(CatalogFailure _, $Res Function(CatalogFailure) __);
}


/// Adds pattern-matching-related methods to [CatalogFailure].
extension CatalogFailurePatterns on CatalogFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CatalogUnreadable value)?  unreadable,TResult Function( CatalogInvalid value)?  invalid,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CatalogUnreadable() when unreadable != null:
return unreadable(_that);case CatalogInvalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CatalogUnreadable value)  unreadable,required TResult Function( CatalogInvalid value)  invalid,}){
final _that = this;
switch (_that) {
case CatalogUnreadable():
return unreadable(_that);case CatalogInvalid():
return invalid(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CatalogUnreadable value)?  unreadable,TResult? Function( CatalogInvalid value)?  invalid,}){
final _that = this;
switch (_that) {
case CatalogUnreadable() when unreadable != null:
return unreadable(_that);case CatalogInvalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unreadable,TResult Function()?  invalid,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CatalogUnreadable() when unreadable != null:
return unreadable();case CatalogInvalid() when invalid != null:
return invalid();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unreadable,required TResult Function()  invalid,}) {final _that = this;
switch (_that) {
case CatalogUnreadable():
return unreadable();case CatalogInvalid():
return invalid();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unreadable,TResult? Function()?  invalid,}) {final _that = this;
switch (_that) {
case CatalogUnreadable() when unreadable != null:
return unreadable();case CatalogInvalid() when invalid != null:
return invalid();case _:
  return null;

}
}

}

/// @nodoc


class CatalogUnreadable implements CatalogFailure {
  const CatalogUnreadable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogUnreadable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogFailure.unreadable()';
}


}




/// @nodoc


class CatalogInvalid implements CatalogFailure {
  const CatalogInvalid();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogInvalid);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CatalogFailure.invalid()';
}


}




// dart format on
