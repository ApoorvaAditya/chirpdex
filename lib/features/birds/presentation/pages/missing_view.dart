import 'package:chirpdex/design_system/adaptive_buttons.dart';
import 'package:chirpdex/features/birds/presentation/routes/birds_routes.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:material_ui/material_ui.dart';

/// A page for a family or bird that does not exist, with a way home.
class MissingView extends StatelessWidget {
  /// Creates the page showing [message].
  const new({required this.message, super.key});

  /// What is missing.
  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(),
    body: SafeArea(child: Message(text: message, home: true)),
  );
}

/// A centred line of text, with a retry or a way home when given.
class Message extends StatelessWidget {
  /// Creates the message.
  const new({required this.text, this.retry, this.home = false, super.key});

  /// The text.
  final String text;

  /// Called by the retry button; no button when null.
  final VoidCallback? retry;

  /// Whether to offer a way back to the browse screen.
  final bool home;

  @override
  Widget build(BuildContext context) {
    final retry = this.retry;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(context.spacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              liveRegion: true,
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge,
              ),
            ),
            if (retry != null) ...[
              SizedBox(height: context.spacing.md),
              AdaptiveButton(
                label: context.l10n.retryButtonLabel,
                onPressed: retry,
              ),
            ],
            if (home) ...[
              SizedBox(height: context.spacing.md),
              AdaptiveButton(
                label: context.l10n.goHomeButtonLabel,
                onPressed: () => const BrowseRoute().go(context),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A spinner that says what is loading.
class Loading extends StatelessWidget {
  /// Creates the spinner.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: CircularProgressIndicator.adaptive(
      semanticsLabel: context.l10n.loadingSemanticLabel,
    ),
  );
}
