import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Application name shown in the OS task switcher and browser tab.
  ///
  /// In en, this message translates to:
  /// **'Chirpdex'**
  String get appTitle;

  /// Screen reader label for loading indicators.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingSemanticLabel;

  /// Button that retries a failed action.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retryButtonLabel;

  /// Button that takes over what was picked and closes the sheet, e.g. of a date.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// Title shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get notFoundTitle;

  /// Body text shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'The page you\'re looking for doesn\'t exist.'**
  String get notFoundMessage;

  /// Button that navigates back to the home screen.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goHomeButtonLabel;

  /// Shown when app initialisation fails before the main UI can load.
  ///
  /// In en, this message translates to:
  /// **'The app couldn\'t start. Please close it and try again.'**
  String get startupErrorMessage;

  /// Shown in place of a part of the UI that failed to build (release builds replace the red error screen with it).
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on this screen. Go back and try again.'**
  String get errorScreenMessage;

  /// Shown when the device has no network connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and try again.'**
  String get networkErrorNoConnection;

  /// Shown when a network request times out.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get networkErrorTimeout;

  /// Shown on HTTP 401.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get networkErrorUnauthorized;

  /// Shown on HTTP 403.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that.'**
  String get networkErrorForbidden;

  /// Shown on HTTP 404.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you were looking for.'**
  String get networkErrorNotFound;

  /// Shown on other HTTP 4xx responses.
  ///
  /// In en, this message translates to:
  /// **'The request couldn\'t be completed.'**
  String get networkErrorRequestRejected;

  /// Shown on HTTP 5xx responses.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again later.'**
  String get networkErrorServer;

  /// Shown when a response cannot be parsed.
  ///
  /// In en, this message translates to:
  /// **'We received an unexpected response. Please try again.'**
  String get networkErrorBadResponse;

  /// Shown when the app cancels a request.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get networkErrorCancelled;

  /// Shown when TLS certificate validation fails.
  ///
  /// In en, this message translates to:
  /// **'A secure connection couldn\'t be established.'**
  String get networkErrorBadCertificate;

  /// Shown for any other network error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get networkErrorUnexpected;

  /// This language's name written in itself (shown in the language picker).
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// Title of the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Tooltip and screen reader label for the settings button.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenTooltip;

  /// Heading of the theme options.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// Theme option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsThemeSystem;

  /// Light theme option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Dark theme option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Heading of the language options.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// Language option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// Shown when settings cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your settings. Please try again.'**
  String get settingsErrorStorage;

  /// Shown when stored settings are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved settings couldn\'t be read, so defaults are in use.'**
  String get settingsErrorCorruptedData;

  /// Section title on the settings screen for saved copies of data.
  ///
  /// In en, this message translates to:
  /// **'Offline data'**
  String get offlineDataSection;

  /// Explains what offline data is and what clearing it does.
  ///
  /// In en, this message translates to:
  /// **'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.'**
  String get offlineDataDescription;

  /// Button that deletes every saved copy of fetched data.
  ///
  /// In en, this message translates to:
  /// **'Clear offline data'**
  String get offlineDataClearButton;

  /// Shown after the saved copies were deleted.
  ///
  /// In en, this message translates to:
  /// **'Offline data cleared.'**
  String get offlineDataCleared;

  /// Shown when some saved copies could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear all offline data. Please try again.'**
  String get offlineDataClearFailed;

  /// Title of the browse screen.
  ///
  /// In en, this message translates to:
  /// **'Chirpdex'**
  String get browseTitle;

  /// Label of the search field on the browse screen.
  ///
  /// In en, this message translates to:
  /// **'Search birds'**
  String get browseSearchLabel;

  /// Hint in the empty search field.
  ///
  /// In en, this message translates to:
  /// **'Name, scientific name or family'**
  String get browseSearchHint;

  /// Accessibility label of the control that switches how the list is browsed.
  ///
  /// In en, this message translates to:
  /// **'Browse by'**
  String get browseModeLabel;

  /// Option: browse the birds by family.
  ///
  /// In en, this message translates to:
  /// **'Families'**
  String get browseModeFamilies;

  /// Option: browse every bird from A to Z.
  ///
  /// In en, this message translates to:
  /// **'A to Z'**
  String get browseModeAlphabetical;

  /// Shown when a search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No birds match “{query}”.'**
  String browseNoResults(String query);

  /// How many birds a search found.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bird} other{{count} birds}}'**
  String browseResultCount(int count);

  /// Error when the bundled bird list is missing or broken.
  ///
  /// In en, this message translates to:
  /// **'The bird list could not be read.'**
  String get catalogErrorUnreadable;

  /// Error when the bundled bird list has no usable entries.
  ///
  /// In en, this message translates to:
  /// **'The bird list holds no usable birds.'**
  String get catalogErrorInvalid;

  /// How many species a family has in the list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 species} other{{count} species}}'**
  String familySpeciesCount(int count);

  /// Shown when a family address has an unknown number.
  ///
  /// In en, this message translates to:
  /// **'There is no family with this number.'**
  String get familyNotFound;

  /// A bird's catalogue number in Chirpdex, such as No. 00042. The digits are an identifier, not a quantity.
  ///
  /// In en, this message translates to:
  /// **'No. {digits}'**
  String dexLabel(String digits);

  /// Shown when a bird address has an unknown number.
  ///
  /// In en, this message translates to:
  /// **'There is no bird with this number.'**
  String get birdNotFound;

  /// Screen reader text of a bird tile.
  ///
  /// In en, this message translates to:
  /// **'{name}, number {digits}'**
  String birdOpenSemanticLabel(String name, String digits);

  /// Title of the songs lane on a bird page.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get laneSongs;

  /// Title of the calls lane on a bird page.
  ///
  /// In en, this message translates to:
  /// **'Calls'**
  String get laneCalls;

  /// Title of the lane for drumming, wing sounds and other sounds.
  ///
  /// In en, this message translates to:
  /// **'Other sounds'**
  String get laneOther;

  /// How many recordings a lane holds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recording} other{{count} recordings}}'**
  String laneCount(int count);

  /// Screen reader text while recordings load.
  ///
  /// In en, this message translates to:
  /// **'Loading recordings'**
  String get recordingsLoading;

  /// Shown when a bird has no recordings.
  ///
  /// In en, this message translates to:
  /// **'xeno-canto has no recordings of this bird yet.'**
  String get recordingsNone;

  /// Shown when the app was built without a xeno-canto key.
  ///
  /// In en, this message translates to:
  /// **'Recordings need a xeno-canto API key, and this build has none.'**
  String get recordingsNeedKey;

  /// xeno-canto's quality rating of a recording, A to E.
  ///
  /// In en, this message translates to:
  /// **'Quality {grade}'**
  String recordingQuality(String grade);

  /// A recording without a quality rating.
  ///
  /// In en, this message translates to:
  /// **'Not rated'**
  String get recordingUnrated;

  /// Length of a recording, minutes and two-digit seconds.
  ///
  /// In en, this message translates to:
  /// **'{minutes}:{seconds}'**
  String recordingLength(int minutes, String seconds);

  /// Credit line of a recording, as its licence asks: who recorded it, the licence and the catalogue number.
  ///
  /// In en, this message translates to:
  /// **'{recordist} · {licence} · {catalogue}'**
  String recordingCredit(String recordist, String licence, String catalogue);

  /// Screen reader text of a recording's sonogram picture.
  ///
  /// In en, this message translates to:
  /// **'Sonogram of a {lane} recording'**
  String sonogramSemanticLabel(String lane);

  /// Screen reader text of a bird's photo.
  ///
  /// In en, this message translates to:
  /// **'Photo of a {name}'**
  String photoSemanticLabel(String name);

  /// Credit line under a bird's photo; the credit is iNaturalist's text, such as (c) Name, some rights reserved (CC BY-NC).
  ///
  /// In en, this message translates to:
  /// **'Photo {credit}'**
  String photoCredit(String credit);

  /// Shown in place of a photo when there is none to show.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get photoUnavailable;

  /// Title of the description section of a bird page.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// Source and licence line under a bird's description.
  ///
  /// In en, this message translates to:
  /// **'From Wikipedia · CC BY-SA'**
  String get aboutSource;

  /// Shown when there is no description.
  ///
  /// In en, this message translates to:
  /// **'Wikipedia has no article on this bird.'**
  String get aboutNone;

  /// Screen reader text while the description loads.
  ///
  /// In en, this message translates to:
  /// **'Loading the description'**
  String get aboutLoading;

  /// Line above a bird's name: its catalogue number and its family's scientific name.
  ///
  /// In en, this message translates to:
  /// **'No. {digits} · {family}'**
  String birdHeaderLine(String digits, String family);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
