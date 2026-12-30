part of 'bird_bloc.dart';

/// One part of a bird page that comes from the network.
@freezed
sealed class MediaSection<T> with _$MediaSection<T> {
  /// Asked for, no answer yet.
  const factory loading() = MediaLoading<T>;

  /// The source answered.
  const factory loaded(T value) = MediaLoaded<T>;

  /// The source could not be asked or did not answer.
  const factory failed(MediaFailure failure) = MediaFailed<T>;
}

/// What a bird page shows.
@freezed
abstract class BirdPage with _$BirdPage {
  /// Creates the page's content.
  const factory({
    required Species bird,

    /// Best rated first; possibly none.
    required MediaSection<List<Recording>> recordings,
    required MediaSection<Option<BirdPhoto>> photo,
    required MediaSection<Option<BirdSummary>> summary,
  }) = _BirdPage;
}

/// Every state of a bird page.
@freezed
sealed class BirdState with _$BirdState {
  /// Nothing requested yet.
  const factory initial() = BirdInitial;

  /// Reading the bird list.
  const factory loading() = BirdLoading;

  /// The list has no bird with that number.
  const factory notFound() = BirdNotFound;

  /// The bird list could not be read.
  const factory failed(CatalogFailure failure) = BirdFailed;

  /// The bird is known; its media fills in part by part.
  const factory ready(BirdPage page) = BirdReady;
}
