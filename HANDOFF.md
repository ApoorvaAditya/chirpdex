# Chirpdex handoff

Written Dec 31, 2026 for a fresh Claude Code session picking up the build.
Read `AGENTS.md` first: it holds the template's rules (DDD layers, no `!`,
`as`, `throw` or `late` in `lib`, colours only in `lib/theme`, no literal
`Text` in widgets, typed routes, 100% coverage, and so on). This file only
covers what is specific to Chirpdex and where the work stopped.

## Goal

Chirpdex is a personal Flutter app for browsing the world's birds with their
photos, songs and calls. It is for the owner's own use first, published to
the app stores later. Platforms: iPhone, Android and web.

## Requirements

- Learn and browse only. No identifying birds from a recording.
- The whole world, about 11,000 species (IOC World Bird List order).
- Find birds by searching a name, filtering by country or region, and
  browsing by family.
- A bird page with a photo, recordings with songs and calls kept apart, a
  description and a range map. "Similar-sounding birds" is dropped for now.
- No accounts. Favourites live on the device and work offline.
- No backend. The app calls the public APIs itself:
  - xeno-canto for recordings and sonograms (needs an API key),
  - iNaturalist for photos and, later, the range map from observations,
  - Wikipedia for the description.
- Only photos with a usable licence, and always credit the photographer.
  All Creative Commons licences are accepted, non-commercial ones included.

## Design

The design source is the "Chirpdex app design" page:
https://claude.ai/artifact/YLTyedHQBqQTSTCrkZzDTt

A white field guide; a sonogram on every recording; coral for songs, teal
for calls, violet for other sounds; a yolk-yellow button; a colour per bird
family; Syne, Schibsted Grotesk and IBM Plex Mono.

**On hold:** the page ends with a "Polish pass, Dec 30" table. Do not apply
it. The owner asked to hold off; a bolder redesign is coming and the owner
reviews it first.

## Decisions made

- Started from `ApoorvaAditya/flutter_app_template` (commit dc8a76d), renamed
  to package `chirpdex`, bundle id `com.apoorvaaditya.chirpdex`.
- The template's counter and posts examples are removed.
- The bird list ships as an asset, `assets/taxonomy/birds.json`
  (schema version 1). It is a sample of 83 species in 38 families for now.
  `tool/import_ioc_list.dart` converts the IOC CSV into that file.
- xeno-canto key comes from `XENO_CANTO_API_KEY` (dart-define, via
  `config/secrets.json`, which git ignores). Without a key the bird page
  shows a "needs a key" message in place of recordings.
- Public APIs use their own Dio (`@Named(publicApis)`) with logging only.
- Recordings are sorted by quality and split into lanes: song wins, then
  call, else other.
- See `docs/bird-data.md` and
  `docs/adr/0018-birds-come-from-public-apis-called-by-the-app.md`.

## What's built (branch `chirpdex-scaffold`, PR #5)

- Browse page: search, Families / A to Z switch, family list, bird grid.
- Family page and bird page: header in the family colour, iNaturalist photo
  with credit, song / call / other lanes with sonograms, Wikipedia summary.
- Theme with the design's colours and fonts, light and dark.
- 351 tests, 100% coverage locally, goldens, pseudo-localization, e2e flow.

## Branches and PRs

- `main`: the template copy only.
- `chirpdex-scaffold`: the first slice. Draft PR #5
  (https://github.com/ApoorvaAditya/chirpdex/pull/5), not merged.
- `chirpdex-player`: branched from `chirpdex-scaffold`, holds this handoff
  and the half-done player work (one WIP commit). No PR yet.
- Dependabot PRs #1 to #4 (GitHub Actions group, Gradle wrapper, Android
  Gradle plugin, Kotlin) are open and untouched. Ask the owner before
  merging them.

## Half-done work (on `chirpdex-player`)

`just_audio` and `audio_service` are added to `pubspec.yaml`. Started:

- `lib/features/birds/domain/playback/playback.dart`: `Playback`
  (idle / active / failed), `NowPlaying`, `PlaybackFailure`.
- `lib/features/birds/domain/playback/i_recording_player.dart`: the player
  interface (play, toggle, seek, loop, half speed, stop).
- `lib/infrastructure/audio/just_audio_recording_player.dart`,
  `recording_controls.dart` (lock-screen controls via `audio_service`) and
  `audio_module.dart`.

Not done: `build_runner` was not rerun cleanly for injectable (the
`injection.config.dart` doesn't register the audio module yet), seven
analyzer infos remain in `lib/infrastructure/audio` (unnecessary `async`,
`Future.syncValue`, a comment reference), and nothing has tests. Plan for
the rest of the slice:

1. App-wide `PlayerBloc` fed by `IRecordingPlayer.changes`.
2. Tap a recording row to play; playhead over the sonogram; tap or drag to
   seek.
3. Mini player above the app, opening a full player page at `/player` (big
   sonogram, play/pause, back and forward 5 s, loop, half speed, credit).
4. Android: `MainActivity` extends `AudioServiceActivity`; manifest gets
   `WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK`,
   the `AudioService` service and `MediaButtonReceiver`. iOS: add
   `UIBackgroundModes` `audio` to `Info.plist` without reformatting it.
5. Tests to 100%, goldens, pseudo-localization, ARB keys in en and es.

## Known issues

- **PR #5's `verify` check fails** in the headless e2e test
  (`test/e2e/app_flow.dart`, around line 69): it waits 10 s for
  "Recordings need a xeno-canto API key" and doesn't find it. CI has network,
  so the real photo and summary load and push the recordings section below
  the fold of the lazy list. Likely fix: scroll to it
  (`scrollUntilVisible`) or keep the e2e offline. The teardown then also
  reports leaks, probably from the unfinished network images. The secrets
  check passes. Everything else passed locally.
- The xeno-canto key is needed in `config/secrets.json` (steps in
  `config/README.md`). The owner has to get it from their xeno-canto account.
- The full IOC list is not imported: worldbirdnames.org was unreachable from
  the build machine. Download the CSV and run `tool/import_ioc_list.dart`.
- Web CORS for xeno-canto, iNaturalist and Wikipedia is unchecked.
- Live API responses were never checked from the build machine (the hosts
  were blocked there). The DTOs follow the public docs.

## Packages

- Approved and added: `just_audio`, `audio_service`.
- Not approved yet, ask before adding: `flutter_map`, `geolocator`,
  `flutter_animate`.
- Ask before adding anything else beyond the template's packages.

## What's left after the player

- Favourites on the device (offline).
- Country / region filter.
- Range map (needs `flutter_map` approval).
- Full IOC list, then the bolder redesign once the owner approves it.

## Next step

Fix the e2e test so PR #5 goes green, merge it, then rebase
`chirpdex-player` onto `main` and finish the player slice.

## Merge rules

- Merge PRs once checks pass, without waiting for the owner's review. The
  owner reviews the app at the end.
- Squash-merge, with the PR title as a conventional commit title
  (for example `feat: add the recording player`).
- Rebase onto `main` first if the branch is behind.
- Delete the branch after the merge.
