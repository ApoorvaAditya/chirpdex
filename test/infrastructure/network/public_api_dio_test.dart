import 'package:app_core/app_core.dart';
import 'package:chirpdex/infrastructure/network/interceptors/logging_interceptor.dart';
import 'package:chirpdex/infrastructure/network/network_module.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogger extends Mock implements AppLogger;

class _NetworkModule extends NetworkModule;

void main() {
  test('the public-API Dio has no base URL and only the logger', () {
    final dio = _NetworkModule().publicApiDio(_MockLogger());
    expect(dio.options.baseUrl, isEmpty);
    expect(dio.options.headers['Accept'], 'application/json');
    expect(
      dio.interceptors.where((i) => i is! LoggingInterceptor).map((i) => '$i'),
      everyElement(contains('ImplyContentType')),
      reason: 'Dio adds its own content-type interceptor',
    );
    expect(dio.interceptors.whereType<LoggingInterceptor>(), hasLength(1));
  });
}
