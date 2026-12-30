import 'package:chirpdex/features/posts/domain/failures/posts_failure.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/l10n/network_failure_message.dart';

/// Localized, user-facing text for [PostsFailure].
extension PostsFailureMessage on PostsFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    PostsNetworkFailure(:final failure) => failure.message(l10n),
  };
}
