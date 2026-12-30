import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/counter/application/update_counter.dart';
import 'package:chirpdex/features/counter/domain/entities/counter.dart';
import 'package:chirpdex/features/counter/domain/failures/counter_failure.dart';
import 'package:chirpdex/features/counter/domain/repositories/i_counter_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Increases the saved counter by one.
@injectable
class IncrementCounter implements UseCase<CounterFailure, Counter, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ICounterRepository _repository;

  @override
  Future<Either<CounterFailure, Counter>> call(NoParams params) =>
      updateCounter(_repository, (value) => value.increment());
}
