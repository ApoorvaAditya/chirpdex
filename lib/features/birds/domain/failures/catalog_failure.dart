import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_failure.freezed.dart';

/// Every way loading the bundled bird list can fail. Both mean the app was
/// built with a broken data file.
@freezed
sealed class CatalogFailure with _$CatalogFailure {
  /// The file is missing or is not JSON.
  const factory unreadable() = CatalogUnreadable;

  /// The file was read but holds no usable list of birds.
  const factory invalid() = CatalogInvalid;
}
