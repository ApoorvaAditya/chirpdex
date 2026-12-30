import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// The bundled list of birds and families. Never throws.
abstract interface class ICatalogRepository {
  /// The catalog. It is read once and kept, so later calls are cheap.
  @useResult
  Future<Either<CatalogFailure, Catalog>> load();
}
