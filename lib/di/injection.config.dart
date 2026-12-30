// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:chirpdex/config/app_config.dart' as _i86;
import 'package:chirpdex/features/birds/application/get_bird_media.dart'
    as _i956;
import 'package:chirpdex/features/birds/application/get_catalog.dart' as _i434;
import 'package:chirpdex/features/birds/data/birds_data_module.dart' as _i167;
import 'package:chirpdex/features/birds/data/datasources/media_apis.dart'
    as _i238;
import 'package:chirpdex/features/birds/data/repositories/bird_media_repositories.dart'
    as _i481;
import 'package:chirpdex/features/birds/data/repositories/catalog_repository_impl.dart'
    as _i126;
import 'package:chirpdex/features/birds/domain/repositories/i_bird_media_repository.dart'
    as _i464;
import 'package:chirpdex/features/birds/domain/repositories/i_catalog_repository.dart'
    as _i530;
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart'
    as _i114;
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart'
    as _i632;
import 'package:chirpdex/features/offline_data/application/clear_offline_data.dart'
    as _i508;
import 'package:chirpdex/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i1012;
import 'package:chirpdex/features/settings/application/get_settings.dart'
    as _i618;
import 'package:chirpdex/features/settings/application/update_locale_preference.dart'
    as _i94;
import 'package:chirpdex/features/settings/application/update_theme_preference.dart'
    as _i970;
import 'package:chirpdex/features/settings/data/datasources/settings_local_data_source.dart'
    as _i739;
import 'package:chirpdex/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i388;
import 'package:chirpdex/features/settings/data/repositories/settings_repository_impl.dart'
    as _i884;
import 'package:chirpdex/features/settings/data/settings_data_module.dart'
    as _i951;
import 'package:chirpdex/features/settings/domain/repositories/i_settings_repository.dart'
    as _i99;
import 'package:chirpdex/features/settings/presentation/bloc/settings_bloc.dart'
    as _i202;
import 'package:chirpdex/infrastructure/app/app_info_module.dart' as _i765;
import 'package:chirpdex/infrastructure/app/flutter_app_lifecycle.dart'
    as _i494;
import 'package:chirpdex/infrastructure/assets/bundle_asset_reader.dart'
    as _i131;
import 'package:chirpdex/infrastructure/logging/logging_module.dart' as _i706;
import 'package:chirpdex/infrastructure/network/connectivity_plus_service.dart'
    as _i780;
import 'package:chirpdex/infrastructure/network/network_module.dart' as _i362;
import 'package:chirpdex/infrastructure/network/no_token_refresher.dart'
    as _i601;
import 'package:chirpdex/infrastructure/network/secure_storage_access_token_provider.dart'
    as _i735;
import 'package:chirpdex/infrastructure/offline/offline_module.dart' as _i1046;
import 'package:chirpdex/infrastructure/reporting/reporting_module.dart'
    as _i906;
import 'package:chirpdex/infrastructure/session/no_session_status.dart'
    as _i660;
import 'package:chirpdex/infrastructure/session/session_data_cleaner.dart'
    as _i836;
import 'package:chirpdex/infrastructure/session/session_module.dart' as _i191;
import 'package:chirpdex/infrastructure/storage/data_erasure_module.dart'
    as _i405;
import 'package:chirpdex/infrastructure/storage/flutter_secure_storage_impl.dart'
    as _i838;
import 'package:chirpdex/infrastructure/storage/hive_key_value_storage_factory.dart'
    as _i686;
import 'package:chirpdex/infrastructure/time/time_module.dart' as _i285;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final loggingModule = _$LoggingModule();
    final settingsDataModule = _$SettingsDataModule();
    final reportingModule = _$ReportingModule();
    final dataErasureModule = _$DataErasureModule();
    final networkModule = _$NetworkModule();
    final birdsDataModule = _$BirdsDataModule();
    await gh.singletonAsync<_i130.AppInfo>(
      () => appInfoModule.appInfo(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.OfflinePolicy>(() => offlineModule.offlinePolicy());
    gh.lazySingleton<_i130.AuthRoutePolicy>(
      () => sessionModule.authRoutePolicy(),
    );
    gh.lazySingleton<_i130.Clock>(() => timeModule.clock());
    gh.lazySingleton<_i130.RandomSource>(() => timeModule.randomSource());
    gh.lazySingleton<_i130.LogPolicy>(
      () => loggingModule.logPolicy(gh<_i86.AppConfig>()),
    );
    gh.lazySingleton<_i130.SecureStorage>(
      () => _i838.FlutterSecureStorageImpl.create(),
    );
    gh.lazySingleton<_i130.IdGenerator>(
      () => timeModule.idGenerator(gh<_i130.RandomSource>()),
    );
    gh.lazySingleton<_i130.ConnectivityService>(
      () => _i780.ConnectivityPlusService.create(),
    );
    await gh.singletonAsync<_i130.KeyValueStorageFactory>(
      () => _i686.HiveKeyValueStorageFactory.create(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.TokenRefresher>(
      () => const _i601.NoTokenRefresher(),
    );
    gh.lazySingleton<_i130.SessionStatus>(() => const _i660.NoSessionStatus());
    gh.lazySingleton<_i130.SessionExpiryListener>(
      () => const _i601.NoSessionExpiryListener(),
    );
    gh.lazySingleton<_i130.AppLifecycle>(
      () => _i494.FlutterAppLifecycle.create(),
    );
    gh.lazySingleton<_i130.AssetReader>(() => _i131.BundleAssetReader.root());
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => settingsDataModule.settingsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'settings',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => offlineModule.offlineCacheStore(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'offline_cache',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.CrashReporter>(
      () => reportingModule.crashReporter(
        gh<_i86.AppConfig>(),
        gh<_i130.AppInfo>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i735.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    gh.lazySingleton<_i130.OfflineCache>(
      () => offlineModule.offlineCache(
        gh<_i130.KeyValueStorage>(instanceName: 'offline_cache'),
      ),
    );
    gh.lazySingleton<_i739.SettingsLocalDataSource>(
      () => _i388.SettingsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i130.AppLogger>(
      () => loggingModule.appLogger(
        gh<_i130.CrashReporter>(),
        gh<_i130.LogPolicy>(),
        gh<_i130.Clock>(),
        gh<_i130.IdGenerator>(),
      ),
    );
    gh.factory<_i508.ClearOfflineData>(
      () => _i508.ClearOfflineData(gh<_i130.OfflineCache>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    gh.lazySingleton<_i99.ISettingsRepository>(
      () => _i884.SettingsRepositoryImpl(
        gh<_i739.SettingsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i530.ICatalogRepository>(
      () => _i126.CatalogRepositoryImpl(
        gh<_i130.AssetReader>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.publicApiDio(gh<_i130.AppLogger>()),
      instanceName: 'publicApis',
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i86.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i618.GetSettings>(
      () => _i618.GetSettings(gh<_i99.ISettingsRepository>()),
    );
    gh.factory<_i94.UpdateLocalePreference>(
      () => _i94.UpdateLocalePreference(gh<_i99.ISettingsRepository>()),
    );
    gh.factory<_i970.UpdateThemePreference>(
      () => _i970.UpdateThemePreference(gh<_i99.ISettingsRepository>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.singleton<_i836.SessionDataCleaner>(
      () => _i836.SessionDataCleaner(
        gh<_i130.SessionStatus>(),
        gh<_i130.LocalDataEraser>(instanceName: 'user_data_eraser'),
        gh<_i130.AppLogger>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i1012.OfflineDataBloc>(
      () => _i1012.OfflineDataBloc(gh<_i508.ClearOfflineData>()),
    );
    gh.lazySingleton<_i238.XenoCantoApi>(
      () => birdsDataModule.xenoCantoApi(
        gh<_i361.Dio>(instanceName: 'publicApis'),
      ),
    );
    gh.lazySingleton<_i238.INaturalistApi>(
      () => birdsDataModule.iNaturalistApi(
        gh<_i361.Dio>(instanceName: 'publicApis'),
      ),
    );
    gh.lazySingleton<_i238.WikipediaApi>(
      () => birdsDataModule.wikipediaApi(
        gh<_i361.Dio>(instanceName: 'publicApis'),
      ),
    );
    gh.factory<_i434.GetCatalog>(
      () => _i434.GetCatalog(gh<_i530.ICatalogRepository>()),
    );
    gh.lazySingleton<_i464.IRecordingRepository>(
      () => _i481.RecordingRepositoryImpl(
        gh<_i238.XenoCantoApi>(),
        gh<_i86.AppConfig>(),
      ),
    );
    gh.factory<_i632.CatalogBloc>(
      () => _i632.CatalogBloc(gh<_i434.GetCatalog>()),
    );
    gh.factory<_i202.SettingsBloc>(
      () => _i202.SettingsBloc(
        gh<_i618.GetSettings>(),
        gh<_i970.UpdateThemePreference>(),
        gh<_i94.UpdateLocalePreference>(),
      ),
    );
    gh.lazySingleton<_i464.ISummaryRepository>(
      () => _i481.SummaryRepositoryImpl(gh<_i238.WikipediaApi>()),
    );
    gh.lazySingleton<_i464.IPhotoRepository>(
      () => _i481.PhotoRepositoryImpl(gh<_i238.INaturalistApi>()),
    );
    gh.factory<_i956.GetRecordings>(
      () => _i956.GetRecordings(gh<_i464.IRecordingRepository>()),
    );
    gh.factory<_i956.GetSummary>(
      () => _i956.GetSummary(gh<_i464.ISummaryRepository>()),
    );
    gh.factory<_i956.GetPhoto>(
      () => _i956.GetPhoto(gh<_i464.IPhotoRepository>()),
    );
    gh.factory<_i114.BirdBloc>(
      () => _i114.BirdBloc(
        gh<_i434.GetCatalog>(),
        gh<_i956.GetRecordings>(),
        gh<_i956.GetPhoto>(),
        gh<_i956.GetSummary>(),
      ),
    );
    return this;
  }
}

class _$AppInfoModule extends _i765.AppInfoModule {}

class _$OfflineModule extends _i1046.OfflineModule {}

class _$SessionModule extends _i191.SessionModule {}

class _$TimeModule extends _i285.TimeModule {}

class _$LoggingModule extends _i706.LoggingModule {}

class _$SettingsDataModule extends _i951.SettingsDataModule {}

class _$ReportingModule extends _i906.ReportingModule {}

class _$DataErasureModule extends _i405.DataErasureModule {}

class _$NetworkModule extends _i362.NetworkModule {}

class _$BirdsDataModule extends _i167.BirdsDataModule {}
