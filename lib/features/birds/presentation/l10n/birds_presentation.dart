import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/value_objects/recording_quality.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/l10n/network_failure_message.dart';
import 'package:chirpdex/theme/sound_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Localized text for [CatalogFailure].
extension CatalogFailureMessage on CatalogFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    CatalogUnreadable() => l10n.catalogErrorUnreadable,
    CatalogInvalid() => l10n.catalogErrorInvalid,
  };
}

/// Localized text for [MediaFailure].
extension MediaFailureMessage on MediaFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    MediaNetworkFailure(:final failure) => failure.message(l10n),
    MediaNeedsKey() => l10n.recordingsNeedKey,
  };
}

/// Localized names of the browse modes.
extension BrowseModeLabel on BrowseMode {
  /// The option's label.
  String label(AppLocalizations l10n) => switch (this) {
    BrowseMode.families => l10n.browseModeFamilies,
    BrowseMode.alphabetical => l10n.browseModeAlphabetical,
  };
}

/// Names and colours of the sound lanes.
extension SoundLanePresentation on SoundLane {
  /// The lane's title.
  String title(AppLocalizations l10n) => switch (this) {
    SoundLane.song => l10n.laneSongs,
    SoundLane.call => l10n.laneCalls,
    SoundLane.other => l10n.laneOther,
  };

  /// The lane's colour.
  Color color(SoundColors sounds) => switch (this) {
    SoundLane.song => sounds.song,
    SoundLane.call => sounds.call,
    SoundLane.other => sounds.other,
  };

  /// The pale colour behind the lane.
  Color wash(SoundColors sounds) => switch (this) {
    SoundLane.song => sounds.songWash,
    SoundLane.call => sounds.callWash,
    SoundLane.other => sounds.otherWash,
  };
}

/// Text about a [Recording].
extension RecordingPresentation on Recording {
  /// The quality rating, such as `Quality A`.
  String qualityLabel(AppLocalizations l10n) => switch (quality) {
    RecordingQuality.a => l10n.recordingQuality('A'),
    RecordingQuality.b => l10n.recordingQuality('B'),
    RecordingQuality.c => l10n.recordingQuality('C'),
    RecordingQuality.d => l10n.recordingQuality('D'),
    RecordingQuality.e => l10n.recordingQuality('E'),
    RecordingQuality.unrated => l10n.recordingUnrated,
  };

  /// The length, such as `0:24`.
  String lengthLabel(AppLocalizations l10n) => l10n.recordingLength(
    length.inMinutes,
    '${length.inSeconds % 60}'.padLeft(2, '0'),
  );

  /// The credit line the licence asks for.
  String creditLabel(AppLocalizations l10n) =>
      l10n.recordingCredit(recordist.value, licence.label, id.catalogue);
}
