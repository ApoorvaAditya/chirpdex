import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:chirpdex/features/birds/domain/repositories/i_catalog_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Loads the bundled list of birds and families.
@injectable
class GetCatalog implements UseCase<CatalogFailure, Catalog, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ICatalogRepository _repository;

  @override
  Future<Either<CatalogFailure, Catalog>> call(NoParams params) =>
      _repository.load();
}
