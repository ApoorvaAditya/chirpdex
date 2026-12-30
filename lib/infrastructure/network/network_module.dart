import 'package:app_core/app_core.dart';
import 'package:chirpdex/config/app_config.dart';
import 'package:chirpdex/infrastructure/network/interceptors/auth_interceptor.dart';
import 'package:chirpdex/infrastructure/network/interceptors/logging_interceptor.dart';
import 'package:chirpdex/infrastructure/network/interceptors/token_refresh_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// Name of the [Dio] for the public APIs Chirpdex reads (xeno-canto,
/// iNaturalist, Wikipedia).
const String publicApis = 'publicApis';

/// Provides the app's configured [Dio]s: one for the app's own backend (none
/// yet), and [publicApis] for the public APIs.
///
/// Feature code never injects [Dio] directly: it is only consumed by
/// Retrofit API clients (`data/datasources/<x>_api.dart`), which in turn sit
/// behind the feature's data-source interface.
@module
abstract class NetworkModule {
  /// Dio with the configured base URL, timeouts and interceptors.
  @lazySingleton
  Dio dio(
    AppConfig config,
    AccessTokenProvider tokens,
    TokenRefresher refresher,
    SessionExpiryListener expiry,
    AppLogger logger,
  ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.apiBaseUrl.uri.toString(),
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json'},
      ),
    );
    // Order matters: the token is attached first; a 401 is then renewed and
    // retried (through the same `dio`, hence the late registration) before
    // the logger sees what is left.
    dio.interceptors.addAll([
      AuthInterceptor(tokens),
      TokenRefreshInterceptor(dio, refresher, expiry),
      LoggingInterceptor(logger),
    ]);
    return dio;
  }

  /// Dio for public APIs on other hosts: each Retrofit client names its own
  /// base URL. It carries no access token, so the app's session can never
  /// leak to another host, and only the logger is attached.
  @lazySingleton
  @Named(publicApis)
  Dio publicApiDio(AppLogger logger) => Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  )..interceptors.add(LoggingInterceptor(logger));
}
