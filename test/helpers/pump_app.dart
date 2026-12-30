import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pumps [widget] inside a [MaterialApp] configured like the real app.
extension PumpApp on WidgetTester {
  /// Pumps [widget] with the app theme and localizations.
  Future<void> pumpApp(
    Widget widget, {
    ThemeData? theme,
    Locale locale = const Locale('en'),
  }) => pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light(),
      locale: locale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: widget,
    ),
  );
}
