part of 'bird_bloc.dart';

/// Inputs to [BirdBloc].
@freezed
sealed class BirdEvent with _$BirdEvent {
  /// Load (or reload) the page of the bird numbered [dex].
  const factory started(DexNumber dex) = BirdStarted;
}
