import 'package:app_core/app_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_failure.freezed.dart';

/// Every way loading a bird's recordings, photo or description can fail.
@freezed
sealed class MediaFailure with _$MediaFailure {
  /// The request failed; [failure] says how.
  const factory network(NetworkFailure failure) = MediaNetworkFailure;

  /// Recordings need a xeno-canto API key, and the app was built without
  /// one. See `config/README.md`.
  const factory needsKey() = MediaNeedsKey;
}
