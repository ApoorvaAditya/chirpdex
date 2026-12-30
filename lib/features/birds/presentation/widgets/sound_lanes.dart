import 'package:app_network_images/app_network_images.dart';
import 'package:chirpdex/design_system/network_picture.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/value_objects/sound_lane.dart';
import 'package:chirpdex/features/birds/presentation/l10n/birds_presentation.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

/// A bird's recordings in their lanes: songs, calls, then other sounds when
/// there are any, each best rated first.
class SoundLanes extends StatelessWidget {
  /// Creates the lanes.
  const new({required this.recordings, super.key});

  /// Every recording of the bird, best rated first.
  final List<Recording> recordings;

  /// How many recordings a lane shows.
  static const int shown = 5;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final lane in SoundLane.values)
        if (recordings.where((r) => r.lane == lane).toList() case final inLane
            when inLane.isNotEmpty || lane != SoundLane.other)
          _Lane(lane: lane, recordings: inLane),
    ],
  );
}

class _Lane extends StatelessWidget {
  const new({required this.lane, required this.recordings});

  final SoundLane lane;
  final List<Recording> recordings;

  @override
  Widget build(BuildContext context) {
    final sounds = context.sounds;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: context.spacing.sm),
      padding: EdgeInsets.all(context.spacing.sm + context.spacing.xs),
      decoration: BoxDecoration(
        color: lane.wash(sounds),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: lane.color(sounds),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                SizedBox(width: context.spacing.sm),
                Expanded(
                  child: Text(
                    lane.title(context.l10n),
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontSize: context.textTheme.titleMedium?.fontSize,
                      color: sounds.onWash,
                    ),
                  ),
                ),
                Text(
                  context.l10n.laneCount(recordings.length),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: sounds.onWash,
                  ),
                ),
              ],
            ),
          ),
          for (final recording in recordings.take(SoundLanes.shown))
            Padding(
              padding: EdgeInsets.only(top: context.spacing.sm),
              child: RecordingRow(recording: recording),
            ),
        ],
      ),
    );
  }
}

/// One recording: its sonogram, length, rating, kinds, place and the credit
/// line its licence asks for.
class RecordingRow extends StatelessWidget {
  /// Creates the row.
  const new({required this.recording, super.key});

  /// The recording shown.
  final Recording recording;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.textTheme.labelMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final details = [
      recording.kinds,
      recording.place,
    ].whereType<Some<Object>>().map((d) => d.value).join(' · ');
    return Material(
      color: context.colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.all(context.spacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: NetworkPicture(
                url: recording.sonogram,
                height: 56,
                fit: BoxFit.fill,
                semantics: ImageSemantics.described(
                  l10n.sonogramSemanticLabel(recording.lane.title(l10n)),
                ).getOrElse((_) => ImageSemantics.decorative),
              ),
            ),
            SizedBox(height: context.spacing.xs),
            Wrap(
              spacing: context.spacing.sm,
              children: [
                Text(recording.lengthLabel(l10n), style: muted),
                Text(recording.qualityLabel(l10n), style: muted),
              ],
            ),
            if (details.isNotEmpty)
              Text(details, style: context.textTheme.bodyMedium),
            Text(recording.creditLabel(l10n), style: muted),
          ],
        ),
      ),
    );
  }
}
