import 'dart:async';

import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/domain/playback/i_recording_player.dart';
import 'package:chirpdex/features/birds/domain/playback/playback.dart';
import 'package:fpdart/fpdart.dart';
import 'package:just_audio/just_audio.dart';

/// [IRecordingPlayer] over just_audio, the one place that touches it: every
/// call into the player is guarded and returned as a failure.
///
/// The just_audio player is made on the first [play], so starting the app
/// (and its tests) never opens the platform's audio session.
final class JustAudioRecordingPlayer implements IRecordingPlayer {
  /// Creates the player; [createPlayer] makes the just_audio player when it
  /// is first needed.
  new(this._createPlayer);

  final AudioPlayer Function() _createPlayer;
  final StreamController<Playback> _changes = StreamController.broadcast();
  final List<StreamSubscription<Object?>> _subscriptions = [];
  AudioPlayer? _player;
  Playback _current = const Playback.idle();

  @override
  Playback get current => _current;

  @override
  Stream<Playback> get changes => _changes.stream;

  void _set(Playback next) {
    if (next == _current) return;
    _current = next;
    _changes.add(next);
  }

  void _update(NowPlaying Function(NowPlaying now) change) {
    if (_current case PlaybackActive(:final now)) {
      _set(Playback.active(change(now)));
    }
  }

  AudioPlayer _ready() => _player ??= _listen(_createPlayer());

  AudioPlayer _listen(AudioPlayer player) {
    _subscriptions.addAll([
      player.playerStateStream.listen(
        (state) => _update(
          (now) => now.copyWith(
            playing:
                state.playing &&
                state.processingState != ProcessingState.completed,
            loading:
                state.processingState == ProcessingState.loading ||
                state.processingState == ProcessingState.buffering,
            position: state.processingState == ProcessingState.completed
                ? now.length
                : now.position,
          ),
        ),
        onError: (Object _, StackTrace _) => _failed(),
      ),
      player.positionStream.listen(
        (position) => _update((now) => now.copyWith(position: position)),
      ),
      player.durationStream.listen(
        (duration) => _update(
          (now) => now.copyWith(duration: Option.fromNullable(duration)),
        ),
      ),
    ]);
    return player;
  }

  void _failed() {
    if (_current case PlaybackActive(:final now)) {
      _set(Playback.failed(recording: now.recording, bird: now.bird));
    }
  }

  Future<Either<PlaybackFailure, Unit>> _guard(
    Future<void> Function(AudioPlayer player) command,
  ) async {
    try {
      await command(_ready());
      return right(unit);
      // The platform player reports failures by throwing; they become values
      // here and nowhere else.
      // ignore: avoid_catches_without_on_clauses
    } catch (_) {
      _failed();
      return left(const PlaybackFailure.unavailable());
    }
  }

  @override
  Future<Either<PlaybackFailure, Unit>> play(
    Recording recording,
    Species bird,
  ) async {
    final looping = switch (_current) {
      PlaybackActive(:final now) => now.looping,
      _ => false,
    };
    final half = switch (_current) {
      PlaybackActive(:final now) => now.halfSpeed,
      _ => false,
    };
    _set(
      Playback.active(
        NowPlaying(
          recording: recording,
          bird: bird,
          position: Duration.zero,
          duration: const None(),
          playing: false,
          loading: true,
          looping: looping,
          halfSpeed: half,
        ),
      ),
    );
    return _guard((player) async {
      await player.setUrl(recording.audio.toString());
      // play() completes only when playback stops, so it is not awaited;
      // its failures arrive on the player's state stream.
      unawaited(player.play().catchError((Object _) => _failed()));
    });
  }

  @override
  Future<Either<PlaybackFailure, Unit>> toggle() => switch (_current) {
    PlaybackActive(:final now) when now.playing => _guard((p) => p.pause()),
    PlaybackActive(:final now) => _guard((player) async {
      if (now.position >= now.length) await player.seek(Duration.zero);
      unawaited(player.play().catchError((Object _) => _failed()));
    }),
    PlaybackIdle() || PlaybackFailed() => Future.value(right(unit)),
  };

  @override
  Future<Either<PlaybackFailure, Unit>> seek(Duration position) =>
      switch (_current) {
        PlaybackActive(:final now) => _guard((player) {
          final target = position < Duration.zero
              ? Duration.zero
              : (position > now.length ? now.length : position);
          _update((now) => now.copyWith(position: target));
          return player.seek(target);
        }),
        PlaybackIdle() || PlaybackFailed() => Future.value(right(unit)),
      };

  @override
  Future<Either<PlaybackFailure, Unit>> setLooping({required bool looping}) {
    _update((now) => now.copyWith(looping: looping));
    return _guard(
      (player) => player.setLoopMode(looping ? LoopMode.one : LoopMode.off),
    );
  }

  @override
  Future<Either<PlaybackFailure, Unit>> setHalfSpeed({required bool half}) {
    _update((now) => now.copyWith(halfSpeed: half));
    return _guard((player) => player.setSpeed(half ? 0.5 : 1));
  }

  @override
  Future<Either<PlaybackFailure, Unit>> stop() async {
    _set(const Playback.idle());
    return switch (_player) {
      null => right(unit),
      _ => _guard((player) => player.stop()),
    };
  }
}
