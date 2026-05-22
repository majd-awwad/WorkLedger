import 'package:workledger/core/database/profile_database.dart';

abstract class AppSettingsRepository {
  Stream<AppSetting?> watchByKey(String key);
  Future<AppSetting?> fetchByKey(String key);
  Future<int> upsertSetting(AppSettingsCompanion entry);
}

class DriftAppSettingsRepository implements AppSettingsRepository {
  DriftAppSettingsRepository(this._dao);

  final AppSettingsDao _dao;

  @override
  Stream<AppSetting?> watchByKey(String key) {
    return _dao.watchByKey(key);
  }

  @override
  Future<AppSetting?> fetchByKey(String key) {
    return _dao.fetchByKey(key);
  }

  @override
  Future<int> upsertSetting(AppSettingsCompanion entry) {
    return _dao.upsertSetting(entry);
  }
}
