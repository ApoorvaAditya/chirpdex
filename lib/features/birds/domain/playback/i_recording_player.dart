import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/domain/playback/playback.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Plays recordings, one at a time, also with the screen off. Never throws.
abstract interface class IRecordingPlayer {
  /// What is playing now.
  Playback get current;

  /// Every change of [current]: commands, position, loading, the end.
  Stream<Playback> get changes;

  /// Loads [recording] of [bird] and plays it from the start.
  @useResult
  Future<Either<PlaybackFailure, Unit>> play(Recording recording, Species bird);

  /// Pauses or resumes what is loaded.
  @useResult
  Future<Either<PlaybackFailure, Unit>> toggle();

  /// Jumps to [position] (kept within the recording).
  @useResult
  Future<Either<PlaybackFailure, Unit>> seek(Duration position);

  /// Plays the recording over and over, or once.
  @useResult
  Future<Either<PlaybackFailure, Unit>> setLooping({required bool looping});

  /// Plays at half speed, pitch kept, or at normal speed.
  @useResult
  Future<Either<PlaybackFailure, Unit>> setHalfSpeed({required bool half});

  /// Stops and unloads what is loaded.
  @useResult
  Future<Either<PlaybackFailure, Unit>> stop();
}
