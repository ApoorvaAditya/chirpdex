import 'package:app_core/app_core.dart';
import 'package:chirpdex/infrastructure/storage/app_storage_namespace.dart';
import 'package:injectable/injectable.dart';

/// DI name of the settings feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.settings]).
const String settingsStorage = 'settings';

/// Registers the settings feature's own storage (its own Hive box), opened
/// before the app starts.
@module
abstract class SettingsDataModule {
  /// The settings feature's isolated store.
  @preResolve
  @singleton
  @Named(settingsStorage)
  Future<KeyValueStorage> settingsKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.settings);
}
