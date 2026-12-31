import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'playback.freezed.dart';

/// What the app is playing, if anything.
@freezed
sealed class Playback with _$Playback {
  /// Nothing is loaded.
  const factory idle() = PlaybackIdle;

  /// A recording is loaded: playing, paused or still loading.
  const factory active(NowPlaying now) = PlaybackActive;

  /// [recording] of [bird] could not be played.
  const factory failed({required Recording recording, required Species bird}) =
      PlaybackFailed;
}

/// The recording that is loaded and where it is.
@freezed
abstract class NowPlaying with _$NowPlaying {
  /// Creates the snapshot.
  const factory({
    required Recording recording,
    required Species bird,
    required Duration position,

    /// The audio's own length once it is known; until then the length
    /// xeno-canto gives is used.
    required Option<Duration> duration,
    required bool playing,
    required bool loading,
    required bool looping,
    required bool halfSpeed,
  }) = _NowPlaying;

  const new _();

  /// The length to measure the playhead against.
  Duration get length => duration.getOrElse(() => recording.length);

  /// How far through it is, from 0 to 1.
  double get progress {
    final total = length.inMilliseconds;
    return total <= 0 ? 0 : (position.inMilliseconds / total).clamp(0.0, 1.0);
  }

  /// Whether [other] is the recording loaded.
  bool isOf(Recording other) => recording.id == other.id;
}

/// Every way a player command can fail: the platform's player refused it.
@freezed
sealed class PlaybackFailure with _$PlaybackFailure {
  /// The audio could not be loaded or the player refused the command.
  const factory unavailable() = PlaybackUnavailable;
}
