// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Playback {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Playback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Playback()';
}


}

/// @nodoc
class $PlaybackCopyWith<$Res>  {
$PlaybackCopyWith(Playback _, $Res Function(Playback) __);
}


/// Adds pattern-matching-related methods to [Playback].
extension PlaybackPatterns on Playback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlaybackIdle value)?  idle,TResult Function( PlaybackActive value)?  active,TResult Function( PlaybackFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlaybackIdle() when idle != null:
return idle(_that);case PlaybackActive() when active != null:
return active(_that);case PlaybackFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlaybackIdle value)  idle,required TResult Function( PlaybackActive value)  active,required TResult Function( PlaybackFailed value)  failed,}){
final _that = this;
switch (_that) {
case PlaybackIdle():
return idle(_that);case PlaybackActive():
return active(_that);case PlaybackFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlaybackIdle value)?  idle,TResult? Function( PlaybackActive value)?  active,TResult? Function( PlaybackFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PlaybackIdle() when idle != null:
return idle(_that);case PlaybackActive() when active != null:
return active(_that);case PlaybackFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function( NowPlaying now)?  active,TResult Function( Recording recording,  Species bird)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlaybackIdle() when idle != null:
return idle();case PlaybackActive() when active != null:
return active(_that.now);case PlaybackFailed() when failed != null:
return failed(_that.recording,_that.bird);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function( NowPlaying now)  active,required TResult Function( Recording recording,  Species bird)  failed,}) {final _that = this;
switch (_that) {
case PlaybackIdle():
return idle();case PlaybackActive():
return active(_that.now);case PlaybackFailed():
return failed(_that.recording,_that.bird);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function( NowPlaying now)?  active,TResult? Function( Recording recording,  Species bird)?  failed,}) {final _that = this;
switch (_that) {
case PlaybackIdle() when idle != null:
return idle();case PlaybackActive() when active != null:
return active(_that.now);case PlaybackFailed() when failed != null:
return failed(_that.recording,_that.bird);case _:
  return null;

}
}

}

/// @nodoc


class PlaybackIdle implements Playback {
  const PlaybackIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Playback.idle()';
}


}




/// @nodoc


class PlaybackActive implements Playback {
  const PlaybackActive(this.now);
  

 final  NowPlaying now;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackActiveCopyWith<PlaybackActive> get copyWith => _$PlaybackActiveCopyWithImpl<PlaybackActive>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackActive&&(identical(other.now, now) || other.now == now));
}


@override
int get hashCode {
    return Object.hash(runtimeType,now);
}

@override
String toString() {
    return 'Playback.active(now: $now)';
}


}

/// @nodoc
abstract mixin class $PlaybackActiveCopyWith<$Res> implements $PlaybackCopyWith<$Res> {
  factory $PlaybackActiveCopyWith(PlaybackActive value, $Res Function(PlaybackActive) _then) = _$PlaybackActiveCopyWithImpl;
@useResult
$Res call({
 NowPlaying now
});


$NowPlayingCopyWith<$Res> get now;

}
/// @nodoc
class _$PlaybackActiveCopyWithImpl<$Res>
    implements $PlaybackActiveCopyWith<$Res> {
  _$PlaybackActiveCopyWithImpl(this._self, this._then);

  final PlaybackActive _self;
  final $Res Function(PlaybackActive) _then;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? now = null,}) {
  return _then(PlaybackActive(
null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as NowPlaying,
  ));
}

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NowPlayingCopyWith<$Res> get now {
  
  return $NowPlayingCopyWith<$Res>(_self.now, (value) {
    return _then(_self.copyWith(now: value));
  });
}
}

/// @nodoc


class PlaybackFailed implements Playback {
  const PlaybackFailed({required this.recording, required this.bird});
  

 final  Recording recording;
 final  Species bird;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackFailedCopyWith<PlaybackFailed> get copyWith => _$PlaybackFailedCopyWithImpl<PlaybackFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackFailed&&(identical(other.recording, recording) || other.recording == recording)&&(identical(other.bird, bird) || other.bird == bird));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recording,bird);
}

@override
String toString() {
    return 'Playback.failed(recording: $recording, bird: $bird)';
}


}

/// @nodoc
abstract mixin class $PlaybackFailedCopyWith<$Res> implements $PlaybackCopyWith<$Res> {
  factory $PlaybackFailedCopyWith(PlaybackFailed value, $Res Function(PlaybackFailed) _then) = _$PlaybackFailedCopyWithImpl;
@useResult
$Res call({
 Recording recording, Species bird
});


$RecordingCopyWith<$Res> get recording;$SpeciesCopyWith<$Res> get bird;

}
/// @nodoc
class _$PlaybackFailedCopyWithImpl<$Res>
    implements $PlaybackFailedCopyWith<$Res> {
  _$PlaybackFailedCopyWithImpl(this._self, this._then);

  final PlaybackFailed _self;
  final $Res Function(PlaybackFailed) _then;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recording = null,Object? bird = null,}) {
  return _then(PlaybackFailed(
recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as Recording,bird: null == bird ? _self.bird : bird // ignore: cast_nullable_to_non_nullable
as Species,
  ));
}

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordingCopyWith<$Res> get recording {
  
  return $RecordingCopyWith<$Res>(_self.recording, (value) {
    return _then(_self.copyWith(recording: value));
  });
}/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesCopyWith<$Res> get bird {
  
  return $SpeciesCopyWith<$Res>(_self.bird, (value) {
    return _then(_self.copyWith(bird: value));
  });
}
}

/// @nodoc
mixin _$NowPlaying {

 Recording get recording; Species get bird; Duration get position;/// The audio's own length once it is known; until then the length
/// xeno-canto gives is used.
 Option<Duration> get duration; bool get playing; bool get loading; bool get looping; bool get halfSpeed;
/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NowPlayingCopyWith<NowPlaying> get copyWith => _$NowPlayingCopyWithImpl<NowPlaying>(this as NowPlaying, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NowPlaying;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NowPlaying&&(identical(other.recording, _this.recording) || other.recording == _this.recording)&&(identical(other.bird, _this.bird) || other.bird == _this.bird)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.duration, _this.duration) || other.duration == _this.duration)&&(identical(other.playing, _this.playing) || other.playing == _this.playing)&&(identical(other.loading, _this.loading) || other.loading == _this.loading)&&(identical(other.looping, _this.looping) || other.looping == _this.looping)&&(identical(other.halfSpeed, _this.halfSpeed) || other.halfSpeed == _this.halfSpeed));
}


@override
int get hashCode {
  final _this = this as NowPlaying;
  return Object.hash(runtimeType,_this.recording,_this.bird,_this.position,_this.duration,_this.playing,_this.loading,_this.looping,_this.halfSpeed);
}

@override
String toString() {
  final _this = this as NowPlaying;
  return 'NowPlaying(recording: ${_this.recording}, bird: ${_this.bird}, position: ${_this.position}, duration: ${_this.duration}, playing: ${_this.playing}, loading: ${_this.loading}, looping: ${_this.looping}, halfSpeed: ${_this.halfSpeed})';
}


}

/// @nodoc
abstract mixin class $NowPlayingCopyWith<$Res>  {
  factory $NowPlayingCopyWith(NowPlaying value, $Res Function(NowPlaying) _then) = _$NowPlayingCopyWithImpl;
@useResult
$Res call({
 Recording recording, Species bird, Duration position, Option<Duration> duration, bool playing, bool loading, bool looping, bool halfSpeed
});


$RecordingCopyWith<$Res> get recording;$SpeciesCopyWith<$Res> get bird;

}
/// @nodoc
class _$NowPlayingCopyWithImpl<$Res>
    implements $NowPlayingCopyWith<$Res> {
  _$NowPlayingCopyWithImpl(this._self, this._then);

  final NowPlaying _self;
  final $Res Function(NowPlaying) _then;

/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recording = null,Object? bird = null,Object? position = null,Object? duration = null,Object? playing = null,Object? loading = null,Object? looping = null,Object? halfSpeed = null,}) {
  return _then(NowPlaying(
recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as Recording,bird: null == bird ? _self.bird : bird // ignore: cast_nullable_to_non_nullable
as Species,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Option<Duration>,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,looping: null == looping ? _self.looping : looping // ignore: cast_nullable_to_non_nullable
as bool,halfSpeed: null == halfSpeed ? _self.halfSpeed : halfSpeed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordingCopyWith<$Res> get recording {
  
  return $RecordingCopyWith<$Res>(_self.recording, (value) {
    return _then(_self.copyWith(recording: value));
  });
}/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesCopyWith<$Res> get bird {
  
  return $SpeciesCopyWith<$Res>(_self.bird, (value) {
    return _then(_self.copyWith(bird: value));
  });
}
}


/// Adds pattern-matching-related methods to [NowPlaying].
extension NowPlayingPatterns on NowPlaying {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NowPlaying value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NowPlaying() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NowPlaying value)  $default,){
final _that = this;
switch (_that) {
case _NowPlaying():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NowPlaying value)?  $default,){
final _that = this;
switch (_that) {
case _NowPlaying() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Recording recording,  Species bird,  Duration position,  Option<Duration> duration,  bool playing,  bool loading,  bool looping,  bool halfSpeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NowPlaying() when $default != null:
return $default(_that.recording,_that.bird,_that.position,_that.duration,_that.playing,_that.loading,_that.looping,_that.halfSpeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Recording recording,  Species bird,  Duration position,  Option<Duration> duration,  bool playing,  bool loading,  bool looping,  bool halfSpeed)  $default,) {final _that = this;
switch (_that) {
case _NowPlaying():
return $default(_that.recording,_that.bird,_that.position,_that.duration,_that.playing,_that.loading,_that.looping,_that.halfSpeed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Recording recording,  Species bird,  Duration position,  Option<Duration> duration,  bool playing,  bool loading,  bool looping,  bool halfSpeed)?  $default,) {final _that = this;
switch (_that) {
case _NowPlaying() when $default != null:
return $default(_that.recording,_that.bird,_that.position,_that.duration,_that.playing,_that.loading,_that.looping,_that.halfSpeed);case _:
  return null;

}
}

}

/// @nodoc


class _NowPlaying extends NowPlaying {
  const _NowPlaying({required this.recording, required this.bird, required this.position, required this.duration, required this.playing, required this.loading, required this.looping, required this.halfSpeed}): super._();
  

@override final  Recording recording;
@override final  Species bird;
@override final  Duration position;
/// The audio's own length once it is known; until then the length
/// xeno-canto gives is used.
@override final  Option<Duration> duration;
@override final  bool playing;
@override final  bool loading;
@override final  bool looping;
@override final  bool halfSpeed;

/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NowPlayingCopyWith<_NowPlaying> get copyWith => __$NowPlayingCopyWithImpl<_NowPlaying>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NowPlaying&&(identical(other.recording, recording) || other.recording == recording)&&(identical(other.bird, bird) || other.bird == bird)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.playing, playing) || other.playing == playing)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.looping, looping) || other.looping == looping)&&(identical(other.halfSpeed, halfSpeed) || other.halfSpeed == halfSpeed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,recording,bird,position,duration,playing,loading,looping,halfSpeed);
}

@override
String toString() {
    return 'NowPlaying(recording: $recording, bird: $bird, position: $position, duration: $duration, playing: $playing, loading: $loading, looping: $looping, halfSpeed: $halfSpeed)';
}


}

/// @nodoc
abstract mixin class _$NowPlayingCopyWith<$Res> implements $NowPlayingCopyWith<$Res> {
  factory _$NowPlayingCopyWith(_NowPlaying value, $Res Function(_NowPlaying) _then) = __$NowPlayingCopyWithImpl;
@override @useResult
$Res call({
 Recording recording, Species bird, Duration position, Option<Duration> duration, bool playing, bool loading, bool looping, bool halfSpeed
});


@override $RecordingCopyWith<$Res> get recording;@override $SpeciesCopyWith<$Res> get bird;

}
/// @nodoc
class __$NowPlayingCopyWithImpl<$Res>
    implements _$NowPlayingCopyWith<$Res> {
  __$NowPlayingCopyWithImpl(this._self, this._then);

  final _NowPlaying _self;
  final $Res Function(_NowPlaying) _then;

/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recording = null,Object? bird = null,Object? position = null,Object? duration = null,Object? playing = null,Object? loading = null,Object? looping = null,Object? halfSpeed = null,}) {
  return _then(_NowPlaying(
recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as Recording,bird: null == bird ? _self.bird : bird // ignore: cast_nullable_to_non_nullable
as Species,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as Duration,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Option<Duration>,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,looping: null == looping ? _self.looping : looping // ignore: cast_nullable_to_non_nullable
as bool,halfSpeed: null == halfSpeed ? _self.halfSpeed : halfSpeed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordingCopyWith<$Res> get recording {
  
  return $RecordingCopyWith<$Res>(_self.recording, (value) {
    return _then(_self.copyWith(recording: value));
  });
}/// Create a copy of NowPlaying
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpeciesCopyWith<$Res> get bird {
  
  return $SpeciesCopyWith<$Res>(_self.bird, (value) {
    return _then(_self.copyWith(bird: value));
  });
}
}

/// @nodoc
mixin _$PlaybackFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlaybackFailure()';
}


}

/// @nodoc
class $PlaybackFailureCopyWith<$Res>  {
$PlaybackFailureCopyWith(PlaybackFailure _, $Res Function(PlaybackFailure) __);
}


/// Adds pattern-matching-related methods to [PlaybackFailure].
extension PlaybackFailurePatterns on PlaybackFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PlaybackUnavailable value)?  unavailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PlaybackUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PlaybackUnavailable value)  unavailable,}){
final _that = this;
switch (_that) {
case PlaybackUnavailable():
return unavailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PlaybackUnavailable value)?  unavailable,}){
final _that = this;
switch (_that) {
case PlaybackUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unavailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PlaybackUnavailable() when unavailable != null:
return unavailable();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unavailable,}) {final _that = this;
switch (_that) {
case PlaybackUnavailable():
return unavailable();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unavailable,}) {final _that = this;
switch (_that) {
case PlaybackUnavailable() when unavailable != null:
return unavailable();case _:
  return null;

}
}

}

/// @nodoc


class PlaybackUnavailable implements PlaybackFailure {
  const PlaybackUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PlaybackFailure.unavailable()';
}


}




// dart format on
