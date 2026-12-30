part of 'catalog_bloc.dart';

/// Inputs to [CatalogBloc].
@freezed
sealed class CatalogEvent with _$CatalogEvent {
  /// Load (or reload) the bird list.
  const factory started() = CatalogStarted;

  /// The search field now holds [text].
  const factory queryChanged(String text) = CatalogQueryChanged;

  /// Browse the list in another way.
  const factory modeChanged(BrowseMode mode) = CatalogModeChanged;
}
