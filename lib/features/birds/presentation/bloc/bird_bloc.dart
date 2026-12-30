import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:chirpdex/features/birds/application/get_bird_media.dart';
import 'package:chirpdex/features/birds/application/get_catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_media.dart';
import 'package:chirpdex/features/birds/domain/entities/recording.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/domain/failures/catalog_failure.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'bird_bloc.freezed.dart';
part 'bird_event.dart';
part 'bird_state.dart';

/// Loads one bird's page: the bird from the list first, then its
/// recordings, photo and description at once. Each part fills in as its
/// source answers, so the page is useful from the first answer.
@injectable
class BirdBloc extends Bloc<BirdEvent, BirdState> {
  /// Creates the bloc. Dispatch [BirdEvent.started] to load.
  new(this._getCatalog, this._getRecordings, this._getPhoto, this._getSummary)
    : super(const BirdState.initial()) {
    on<BirdEvent>(_onEvent, transformer: restartable());
  }

  final GetCatalog _getCatalog;
  final GetRecordings _getRecordings;
  final GetPhoto _getPhoto;
  final GetSummary _getSummary;

  Future<void> _onEvent(BirdEvent event, Emitter<BirdState> emit) =>
      switch (event) {
        BirdStarted(:final dex) => _onStarted(dex, emit),
      };

  Future<void> _onStarted(DexNumber dex, Emitter<BirdState> emit) async {
    emit(const BirdState.loading());
    switch (await _getCatalog(const NoParams())) {
      case Left(:final value):
        emit(BirdState.failed(value));
      case Right(:final value):
        switch (value.bird(dex)) {
          case None():
            emit(const BirdState.notFound());
          case Some(value: final bird):
            await _loadMedia(bird, emit);
        }
    }
  }

  Future<void> _loadMedia(Species bird, Emitter<BirdState> emit) async {
    var page = BirdPage(
      bird: bird,
      recordings: const MediaSection.loading(),
      photo: const MediaSection.loading(),
      summary: const MediaSection.loading(),
    );
    emit(BirdState.ready(page));

    void show(BirdPage Function(BirdPage page) change) {
      page = change(page);
      emit(BirdState.ready(page));
    }

    await Future.wait([
      _getRecordings(
        bird.scientific,
      ).then((result) => show((p) => p.copyWith(recordings: _section(result)))),
      _getPhoto(bird.scientific)
          .then((result) => show((p) => p.copyWith(photo: _section(result)))),
      _getSummary(bird.scientific)
          .then((result) => show((p) => p.copyWith(summary: _section(result)))),
    ]);
  }

  static MediaSection<T> _section<T>(Either<MediaFailure, T> result) =>
      result.match(MediaSection.failed, MediaSection.loaded);
}
