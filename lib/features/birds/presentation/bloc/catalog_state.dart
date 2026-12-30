part of 'catalog_bloc.dart';

/// The ways to browse the bird list when nothing is searched for.
enum BrowseMode {
  /// Families in taxonomic order.
  families,

  /// Every bird from A to Z.
  alphabetical,
}

/// Every state of the bird list.
@freezed
sealed class CatalogState with _$CatalogState {
  /// Nothing requested yet.
  const factory initial() = CatalogInitial;

  /// Reading the list.
  const factory loading() = CatalogLoading;

  /// The list could not be read; dispatch [CatalogEvent.started] to retry.
  const factory failed(CatalogFailure failure) = CatalogFailed;

  /// The list is loaded. An empty [query] means nothing is searched for;
  /// [typed] is the search text as typed, and [mode] says how to browse.
  const factory ready({
    required Catalog catalog,
    required SearchText query,
    required String typed,
    required BrowseMode mode,
  }) = CatalogReady;
}
