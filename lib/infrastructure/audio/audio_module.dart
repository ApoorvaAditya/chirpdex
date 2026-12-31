import 'package:app_core/app_core.dart';
import 'package:audio_service/audio_service.dart';
import 'package:chirpdex/features/birds/domain/playback/i_recording_player.dart';
import 'package:chirpdex/infrastructure/audio/just_audio_recording_player.dart';
import 'package:chirpdex/infrastructure/audio/recording_controls.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';

/// Provides the app's one [IRecordingPlayer], with the lock screen's
/// controls when the platform has them.
@module
abstract class AudioModule {
  /// The player. Without audio_service (tests, or a platform it does not
  /// support) recordings still play, only not from the lock screen.
  @preResolve
  @lazySingleton
  Future<IRecordingPlayer> recordingPlayer(AppLogger logger) async {
    final player = JustAudioRecordingPlayer(AudioPlayer.new);
    await connectControls(player, logger, AudioService.init);
    return player;
  }

  /// Connects [player] to the system's media controls through [init]
  /// (`AudioService.init`). A failure is logged, never thrown.
  static Future<void> connectControls(
    IRecordingPlayer player,
    AppLogger logger,
    Future<RecordingControls> Function({
      required RecordingControls Function() builder,
      AudioServiceConfig? config,
    })
    init,
  ) async {
    try {
      await init(
        builder: () => RecordingControls(player),
        config: const AudioServiceConfig(
          androidNotificationChannelId: 'com.apoorvaaditya.chirpdex.playback',
          androidNotificationChannelName: 'Playback',
          androidNotificationOngoing: true,
        ),
      );
      // audio_service reports a platform without media controls by
      // throwing; that only costs the lock-screen controls.
      // ignore: avoid_catches_without_on_clauses
    } catch (error) {
      logger.warning('No lock-screen controls', error: error);
    }
  }
}
