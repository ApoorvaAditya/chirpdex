import 'package:app_network_images/app_network_images.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:chirpdex/design_system/network_picture.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/l10n/birds_presentation.dart';
import 'package:chirpdex/features/birds/presentation/pages/missing_view.dart';
import 'package:chirpdex/features/birds/presentation/widgets/sound_lanes.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

/// A bird's page: the header in its family's colour, its songs and calls in
/// separate lanes, and what Wikipedia says about it. Expects a [BirdBloc]
/// above it.
class BirdView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<BirdBloc, BirdState>(
    builder: (context, state) => switch (state) {
      BirdInitial() || BirdLoading() => const Scaffold(body: Loading()),
      BirdNotFound() => MissingView(message: context.l10n.birdNotFound),
      BirdFailed(:final failure) => MissingView(
        message: failure.message(context.l10n),
      ),
      BirdReady(:final page) => _Page(page: page),
    },
  );
}

class _Page extends StatelessWidget {
  const new({required this.page});

  final BirdPage page;

  @override
  Widget build(BuildContext context) {
    final colour = context.sounds.family(page.bird.family.number.value);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colour,
        foregroundColor: context.sounds.onFamily,
      ),
      body: ConstrainedContent(
        child: ListView(
          children: [
            _Header(bird: page.bird, photo: page.photo),
            Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Recordings(section: page.recordings),
                  SizedBox(height: context.spacing.md),
                  _About(section: page.summary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const new({required this.bird, required this.photo});

  final Species bird;
  final MediaSection<Option<BirdPhoto>> photo;

  @override
  Widget build(BuildContext context) {
    final ink = context.sounds.onFamily;
    final l10n = context.l10n;
    final shown = switch (photo) {
      MediaLoaded(value: Some(:final value)) => value,
      _ => null,
    };
    return Container(
      decoration: BoxDecoration(
        color: context.sounds.family(bird.family.number.value),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      padding: EdgeInsetsDirectional.fromSTEB(
        context.spacing.md,
        0,
        context.spacing.md,
        context.spacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.birdHeaderLine(bird.dex.digits, bird.family.scientific.value),
            style: context.textTheme.labelMedium?.copyWith(color: ink),
          ),
          SizedBox(height: context.spacing.xs),
          Semantics(
            header: true,
            child: Text(
              bird.english.value,
              style: context.textTheme.displaySmall?.copyWith(color: ink),
            ),
          ),
          SizedBox(height: context.spacing.xs),
          Text(
            bird.scientific.value,
            style: context.textTheme.bodyLarge?.copyWith(
              fontStyle: FontStyle.italic,
              color: ink,
            ),
          ),
          if (shown != null) ...[
            SizedBox(height: context.spacing.md),
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: NetworkPicture(
                  url: shown.url,
                  semantics: ImageSemantics.described(
                    l10n.photoSemanticLabel(bird.english.value),
                  ).getOrElse((_) => ImageSemantics.decorative),
                ),
              ),
            ),
            SizedBox(height: context.spacing.xs),
            Text(
              l10n.photoCredit(shown.credit.value),
              style: context.textTheme.labelSmall?.copyWith(color: ink),
            ),
          ],
        ],
      ),
    );
  }
}

class _Recordings extends StatelessWidget {
  const new({required this.section});

  final MediaSection<List<Recording>> section;

  @override
  Widget build(BuildContext context) => switch (section) {
    MediaLoading() => Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: Center(
        child: CircularProgressIndicator.adaptive(
          semanticsLabel: context.l10n.recordingsLoading,
        ),
      ),
    ),
    MediaLoaded(:final value) when value.isEmpty => _Note(
      text: context.l10n.recordingsNone,
    ),
    MediaLoaded(:final value) => SoundLanes(recordings: value),
    MediaFailed(:final failure) => _Note(text: failure.message(context.l10n)),
  };
}

class _About extends StatelessWidget {
  const new({required this.section});

  final MediaSection<Option<BirdSummary>> section;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(
        header: true,
        child: Text(
          context.l10n.aboutTitle,
          style: context.textTheme.headlineSmall,
        ),
      ),
      SizedBox(height: context.spacing.sm),
      switch (section) {
        MediaLoading() => CircularProgressIndicator.adaptive(
          semanticsLabel: context.l10n.aboutLoading,
        ),
        MediaLoaded(value: Some(:final value)) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value.text.value, style: context.textTheme.bodyLarge),
            SizedBox(height: context.spacing.xs),
            Text(
              context.l10n.aboutSource,
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        MediaLoaded(value: None()) => _Note(text: context.l10n.aboutNone),
        MediaFailed(:final failure) => _Note(
          text: failure.message(context.l10n),
        ),
      },
    ],
  );
}

class _Note extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Text(
      text,
      style: context.textTheme.bodyMedium?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    ),
  );
}
