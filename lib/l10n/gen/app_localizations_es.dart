// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Chirpdex';

  @override
  String get loadingSemanticLabel => 'Cargando';

  @override
  String get retryButtonLabel => 'Reintentar';

  @override
  String get doneButtonLabel => 'Listo';

  @override
  String get notFoundTitle => 'Página no encontrada';

  @override
  String get notFoundMessage => 'La página que buscas no existe.';

  @override
  String get goHomeButtonLabel => 'Ir al inicio';

  @override
  String get startupErrorMessage =>
      'La aplicación no pudo iniciarse. Ciérrala e inténtalo de nuevo.';

  @override
  String get errorScreenMessage =>
      'Algo salió mal en esta pantalla. Vuelve atrás e inténtalo de nuevo.';

  @override
  String get networkErrorNoConnection =>
      'Sin conexión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get networkErrorTimeout =>
      'La solicitud tardó demasiado. Inténtalo de nuevo.';

  @override
  String get networkErrorUnauthorized =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get networkErrorForbidden => 'No tienes permiso para hacer eso.';

  @override
  String get networkErrorNotFound => 'No encontramos lo que buscabas.';

  @override
  String get networkErrorRequestRejected =>
      'No se pudo completar la solicitud.';

  @override
  String get networkErrorServer =>
      'Algo salió mal en nuestro servidor. Inténtalo más tarde.';

  @override
  String get networkErrorBadResponse =>
      'Recibimos una respuesta inesperada. Inténtalo de nuevo.';

  @override
  String get networkErrorCancelled => 'La solicitud se canceló.';

  @override
  String get networkErrorBadCertificate =>
      'No se pudo establecer una conexión segura.';

  @override
  String get networkErrorUnexpected => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get languageName => 'Español';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsOpenTooltip => 'Abrir ajustes';

  @override
  String get settingsThemeSection => 'Tema';

  @override
  String get settingsThemeSystem => 'Predeterminado del sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsErrorStorage =>
      'No se pudieron guardar tus ajustes. Inténtalo de nuevo.';

  @override
  String get settingsErrorCorruptedData =>
      'No se pudieron leer tus ajustes guardados; se usan los predeterminados.';

  @override
  String get offlineDataSection => 'Datos sin conexión';

  @override
  String get offlineDataDescription =>
      'Las copias guardadas permiten mostrar tus últimos datos cuando no tienes conexión. Borrarlas libera espacio; la próxima vez que estés sin conexión esos datos no estarán disponibles.';

  @override
  String get offlineDataClearButton => 'Borrar datos sin conexión';

  @override
  String get offlineDataCleared => 'Datos sin conexión borrados.';

  @override
  String get offlineDataClearFailed =>
      'No se pudieron borrar todos los datos sin conexión. Inténtalo de nuevo.';

  @override
  String get browseTitle => 'Chirpdex';

  @override
  String get browseSearchLabel => 'Buscar aves';

  @override
  String get browseSearchHint => 'Nombre, nombre científico o familia';

  @override
  String get browseModeLabel => 'Explorar por';

  @override
  String get browseModeFamilies => 'Familias';

  @override
  String get browseModeAlphabetical => 'De la A a la Z';

  @override
  String browseNoResults(String query) {
    return 'Ninguna ave coincide con «$query».';
  }

  @override
  String browseResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aves',
      one: '1 ave',
    );
    return '$_temp0';
  }

  @override
  String get catalogErrorUnreadable => 'No se pudo leer la lista de aves.';

  @override
  String get catalogErrorInvalid =>
      'La lista de aves no contiene aves válidas.';

  @override
  String familySpeciesCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString especies',
      one: '1 especie',
    );
    return '$_temp0';
  }

  @override
  String get familyNotFound => 'No hay ninguna familia con este número.';

  @override
  String dexLabel(String digits) {
    return 'N.º $digits';
  }

  @override
  String get birdNotFound => 'No hay ninguna ave con este número.';

  @override
  String birdOpenSemanticLabel(String name, String digits) {
    return '$name, número $digits';
  }

  @override
  String get laneSongs => 'Cantos';

  @override
  String get laneCalls => 'Reclamos';

  @override
  String get laneOther => 'Otros sonidos';

  @override
  String laneCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString grabaciones',
      one: '1 grabación',
    );
    return '$_temp0';
  }

  @override
  String get recordingsLoading => 'Cargando grabaciones';

  @override
  String get recordingsNone =>
      'xeno-canto aún no tiene grabaciones de esta ave.';

  @override
  String get recordingsNeedKey =>
      'Las grabaciones necesitan una clave de la API de xeno-canto, y esta compilación no tiene ninguna.';

  @override
  String recordingQuality(String grade) {
    return 'Calidad $grade';
  }

  @override
  String get recordingUnrated => 'Sin valorar';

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
    return 'Sonograma de una grabación de $lane';
  }

  @override
  String photoSemanticLabel(String name) {
    return 'Foto de un $name';
  }

  @override
  String photoCredit(String credit) {
    return 'Foto $credit';
  }

  @override
  String get photoUnavailable => 'Sin foto';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get aboutSource => 'De Wikipedia · CC BY-SA';

  @override
  String get aboutNone => 'Wikipedia no tiene ningún artículo sobre esta ave.';

  @override
  String get aboutLoading => 'Cargando la descripción';

  @override
  String birdHeaderLine(String digits, String family) {
    return 'N.º $digits · $family';
  }
}
