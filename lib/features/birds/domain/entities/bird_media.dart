import 'package:app_core/app_core.dart';
import 'package:chirpdex/features/birds/domain/value_objects/credit.dart';
import 'package:chirpdex/features/birds/domain/value_objects/licence.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bird_media.freezed.dart';

/// A photo of a bird from iNaturalist, under a licence Chirpdex may use.
@freezed
abstract class BirdPhoto with _$BirdPhoto {
  /// Creates a photo from already-validated parts.
  const factory({
    required HttpUrl url,

    /// The photographer's credit as iNaturalist writes it.
    required Credit credit,
    required Licence licence,
  }) = _BirdPhoto;
}

/// The opening of a bird's Wikipedia article.
@freezed
abstract class BirdSummary with _$BirdSummary {
  /// Creates a summary from already-validated parts.
  const factory({required SummaryText text, required HttpUrl article}) =
      _BirdSummary;
}

/// The text of a [BirdSummary]: 1 to [maxLength] characters, trimmed.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SummaryText with _$SummaryText {
  const new _();

  const factory _internal(String value) = _SummaryText;

  /// Longest allowed text; longer summaries are cut at a sentence.
  static const int maxLength = 1200;

  /// Trims [input] and cuts it after the last full sentence that fits.
  /// `None` when nothing is left.
  static Option<SummaryText> create(String input) {
    final tidy = input.trim();
    if (tidy.isEmpty) return const None();
    if (tidy.length <= maxLength) return Some(SummaryText._internal(tidy));
    final cut = tidy.substring(0, maxLength);
    final end = cut.lastIndexOf('. ');
    return Some(
      SummaryText._internal(end > 0 ? cut.substring(0, end + 1) : '$cut…'),
    );
  }
}
