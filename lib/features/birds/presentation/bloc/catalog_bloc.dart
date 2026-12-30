import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:chirpdex/features/birds/application/get_catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'catalog_bloc.freezed.dart';
part 'catalog_event.dart';
part 'catalog_state.dart';

/// Loads the bird list and keeps what the browse screen shows: the search
/// text and the way of browsing. `started` also reloads after an error.
@injectable
class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  /// Creates the bloc. Dispatch [CatalogEvent.started] to load.
  new(this._getCatalog) : super(const CatalogState.initial()) {
    on<CatalogEvent>(_onEvent, transformer: sequential());
  }

  final GetCatalog _getCatalog;

  Future<void> _onEvent(CatalogEvent event, Emitter<CatalogState> emit) =>
      switch (event) {
        CatalogStarted() => _onStarted(emit),
        CatalogQueryChanged(:final text) => _update(
          emit,
          (ready) => ready.copyWith(query: SearchText.of(text), typed: text),
        ),
        CatalogModeChanged(:final mode) => _update(
          emit,
          (ready) => ready.copyWith(mode: mode),
        ),
      };

  Future<void> _onStarted(Emitter<CatalogState> emit) async {
    emit(const CatalogState.loading());
    final result = await _getCatalog(const NoParams());
    emit(
      result.match(
        CatalogState.failed,
        (catalog) => CatalogState.ready(
          catalog: catalog,
          query: SearchText.of(''),
          typed: '',
          mode: BrowseMode.families,
        ),
      ),
    );
  }

  /// Changes a ready state; before the list is loaded there is nothing to
  /// change.
  Future<void> _update(
    Emitter<CatalogState> emit,
    CatalogReady Function(CatalogReady ready) change,
  ) async {
    if (state case final CatalogReady ready) emit(change(ready));
  }
}
