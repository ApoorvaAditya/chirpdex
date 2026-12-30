// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Chirpdex';

  @override
  String get loadingSemanticLabel => 'Loading';

  @override
  String get retryButtonLabel => 'Try again';

  @override
  String get doneButtonLabel => 'Done';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundMessage => 'The page you\'re looking for doesn\'t exist.';

  @override
  String get goHomeButtonLabel => 'Go to home';

  @override
  String get startupErrorMessage =>
      'The app couldn\'t start. Please close it and try again.';

  @override
  String get errorScreenMessage =>
      'Something went wrong on this screen. Go back and try again.';

  @override
  String get networkErrorNoConnection =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get networkErrorTimeout =>
      'The request took too long. Please try again.';

  @override
  String get networkErrorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get networkErrorForbidden => 'You don\'t have permission to do that.';

  @override
  String get networkErrorNotFound =>
      'We couldn\'t find what you were looking for.';

  @override
  String get networkErrorRequestRejected =>
      'The request couldn\'t be completed.';

  @override
  String get networkErrorServer =>
      'Something went wrong on our side. Please try again later.';

  @override
  String get networkErrorBadResponse =>
      'We received an unexpected response. Please try again.';

  @override
  String get networkErrorCancelled => 'The request was cancelled.';

  @override
  String get networkErrorBadCertificate =>
      'A secure connection couldn\'t be established.';

  @override
  String get networkErrorUnexpected =>
      'Something went wrong. Please try again.';

  @override
  String get languageName => 'English';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsOpenTooltip => 'Open settings';

  @override
  String get settingsThemeSection => 'Theme';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsErrorStorage =>
      'Couldn\'t save your settings. Please try again.';

  @override
  String get settingsErrorCorruptedData =>
      'Your saved settings couldn\'t be read, so defaults are in use.';

  @override
  String get offlineDataSection => 'Offline data';

  @override
  String get offlineDataDescription =>
      'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.';

  @override
  String get offlineDataClearButton => 'Clear offline data';

  @override
  String get offlineDataCleared => 'Offline data cleared.';

  @override
  String get offlineDataClearFailed =>
      'Couldn\'t clear all offline data. Please try again.';

  @override
  String get browseTitle => 'Chirpdex';

  @override
  String get browseSearchLabel => 'Search birds';

  @override
  String get browseSearchHint => 'Name, scientific name or family';

  @override
  String get browseModeLabel => 'Browse by';

  @override
  String get browseModeFamilies => 'Families';

  @override
  String get browseModeAlphabetical => 'A to Z';

  @override
  String browseNoResults(String query) {
    return 'No birds match “$query”.';
  }

  @override
  String browseResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString birds',
      one: '1 bird',
    );
    return '$_temp0';
  }

  @override
  String get catalogErrorUnreadable => 'The bird list could not be read.';

  @override
  String get catalogErrorInvalid => 'The bird list holds no usable birds.';

  @override
  String familySpeciesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString species',
      one: '1 species',
    );
    return '$_temp0';
  }

  @override
  String get familyNotFound => 'There is no family with this number.';

  @override
  String dexLabel(String digits) {
    return 'No. $digits';
  }

  @override
  String get birdNotFound => 'There is no bird with this number.';

  @override
  String birdOpenSemanticLabel(String name, String digits) {
    return '$name, number $digits';
  }

  @override
  String get laneSongs => 'Songs';

  @override
  String get laneCalls => 'Calls';

  @override
  String get laneOther => 'Other sounds';

  @override
  String laneCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString recordings',
      one: '1 recording',
    );
    return '$_temp0';
  }

  @override
  String get recordingsLoading => 'Loading recordings';

  @override
  String get recordingsNone => 'xeno-canto has no recordings of this bird yet.';

  @override
  String get recordingsNeedKey =>
      'Recordings need a xeno-canto API key, and this build has none.';

  @override
  String recordingQuality(String grade) {
    return 'Quality $grade';
  }

  @override
  String get recordingUnrated => 'Not rated';

  @override
  String recordingLength(int minutes, String seconds) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$minutesString:$seconds';
  }

  @override
  String recordingCredit(String recordist, String licence, String catalogue) {
    return '$recordist · $licence · $catalogue';
  }

  @override
  String sonogramSemanticLabel(String lane) {
    return 'Sonogram of a $lane recording';
  }

  @override
  String photoSemanticLabel(String name) {
    return 'Photo of a $name';
  }

  @override
  String photoCredit(String credit) {
    return 'Photo $credit';
  }

  @override
  String get photoUnavailable => 'No photo';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutSource => 'From Wikipedia · CC BY-SA';

  @override
  String get aboutNone => 'Wikipedia has no article on this bird.';

  @override
  String get aboutLoading => 'Loading the description';

  @override
  String birdHeaderLine(String digits, String family) {
    return 'No. $digits · $family';
  }
}
