import 'package:chirpdex/features/birds/data/datasources/media_apis.dart';
import 'package:chirpdex/infrastructure/network/network_module.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// Provides the Retrofit clients of the public APIs on the public-API `Dio`.
@module
abstract class BirdsDataModule {
  /// The xeno-canto client.
  @lazySingleton
  XenoCantoApi xenoCantoApi(@Named(publicApis) Dio dio) => XenoCantoApi(dio);

  /// The iNaturalist client.
  @lazySingleton
  INaturalistApi iNaturalistApi(@Named(publicApis) Dio dio) =>
      INaturalistApi(dio);

  /// The Wikipedia client.
  @lazySingleton
  WikipediaApi wikipediaApi(@Named(publicApis) Dio dio) => WikipediaApi(dio);
}
