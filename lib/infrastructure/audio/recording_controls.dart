import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:chirpdex/features/birds/domain/playback/i_recording_player.dart';
import 'package:chirpdex/features/birds/domain/playback/playback.dart';

/// The lock screen's and notification's controls for the [IRecordingPlayer]:
/// they show what is playing and send play, pause, seek and stop back to it.
/// audio_service keeps the app playing with the screen off.
final class RecordingControls extends BaseAudioHandler with SeekHandler {
  /// Mirrors [_player] into the system's media controls.
  new(this._player) {
    _subscription = _player.changes.listen(_show);
    _show(_player.current);
  }

  final IRecordingPlayer _player;
  StreamSubscription<Playback>? _subscription;

  void _show(Playback playback) {
    switch (playback) {
      case PlaybackIdle() || PlaybackFailed():
        mediaItem.add(null);
        playbackState.add(PlaybackState());
      case PlaybackActive(:final now):
        mediaItem.add(
          MediaItem(
            id: now.recording.audio.toString(),
            title: now.bird.english.value,
            album: now.bird.scientific.value,
            artist: now.recording.recordist.value,
            duration: now.length,
            artUri: now.recording.sonogram.uri,
          ),
        );
        playbackState.add(
          PlaybackState(
            controls: [
              if (now.playing) MediaControl.pause else MediaControl.play,
              MediaControl.stop,
            ],
            systemActions: const {MediaAction.seek},
            androidCompactActionIndices: const [0, 1],
            processingState: now.loading
                ? AudioProcessingState.loading
                : AudioProcessingState.ready,
            playing: now.playing,
            updatePosition: now.position,
            speed: now.halfSpeed ? 0.5 : 1,
          ),
        );
    }
  }

  bool get _playing => switch (_player.current) {
    PlaybackActive(:final now) => now.playing,
    PlaybackIdle() || PlaybackFailed() => false,
  };

  // The system's buttons have nowhere to show a failure; the player reports
  // it on its own stream, which the app shows.
  @override
  Future<void> play() async {
    if (!_playing) final _ = await _player.toggle();
  }

  @override
  Future<void> pause() async {
    if (_playing) final _ = await _player.toggle();
  }

  @override
  Future<void> seek(Duration position) async {
    final _ = await _player.seek(position);
  }

  @override
  Future<void> stop() async {
    final _ = await _player.stop();
    await super.stop();
  }

  /// Stops mirroring the player.
  Future<void> close() async => _subscription?.cancel();
}
