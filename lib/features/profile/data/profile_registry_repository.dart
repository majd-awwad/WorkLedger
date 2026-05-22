import 'package:workledger/core/database/master_database.dart';

abstract class ProfileRegistryRepository {
  Stream<List<ProfilesRegistryData>> watchAllProfiles();
  Stream<ProfilesRegistryData?> watchActiveProfile();
  Future<ProfilesRegistryData?> fetchProfile(int id);
  Future<int> createProfile(ProfilesRegistryCompanion entry);
  Future<void> updateProfile(ProfilesRegistryData entry);
  Future<void> setActiveProfile(int profileId);
  Future<void> deleteProfile(int id);
}

class DriftProfileRegistryRepository implements ProfileRegistryRepository {
  DriftProfileRegistryRepository(this._dao);

  final ProfilesRegistryDao _dao;

  @override
  Stream<List<ProfilesRegistryData>> watchAllProfiles() {
    return _dao.watchAllProfiles();
  }

  @override
  Stream<ProfilesRegistryData?> watchActiveProfile() {
    return _dao.watchActiveProfile();
  }

  @override
  Future<ProfilesRegistryData?> fetchProfile(int id) {
    return _dao.fetchProfile(id);
  }

  @override
  Future<int> createProfile(ProfilesRegistryCompanion entry) {
    return _dao.insertProfile(entry);
  }

  @override
  Future<void> updateProfile(ProfilesRegistryData entry) {
    return _dao.updateProfile(entry);
  }

  @override
  Future<void> setActiveProfile(int profileId) {
    return _dao.setActiveProfile(profileId);
  }

  @override
  Future<void> deleteProfile(int id) async {
    await (_dao.delete(_dao.profilesRegistry)..where((t) => t.id.equals(id))).go();
  }
}
