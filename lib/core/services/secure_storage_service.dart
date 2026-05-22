import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'secure_storage_keys.dart';

class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<void> writePinHash(String value) {
    return _storage.write(key: SecureStorageKeys.pinHash, value: value);
  }

  Future<String?> readPinHash() {
    return _storage.read(key: SecureStorageKeys.pinHash);
  }

  Future<void> writeMasterPinHash(String value) {
    return _storage.write(key: SecureStorageKeys.masterPinHash, value: value);
  }

  Future<String?> readMasterPinHash() {
    return _storage.read(key: SecureStorageKeys.masterPinHash);
  }

  Future<void> writeBackupEncryptionKey(String value) {
    return _storage.write(
      key: SecureStorageKeys.backupEncryptionKey,
      value: value,
    );
  }

  Future<String?> readBackupEncryptionKey() {
    return _storage.read(key: SecureStorageKeys.backupEncryptionKey);
  }

  Future<void> write({required String key, required String value}) {
    return _storage.write(key: key, value: value);
  }

  Future<String?> read(String key) {
    return _storage.read(key: key);
  }

  Future<void> delete(String key) {
    return _storage.delete(key: key);
  }

  Future<void> deleteAll() {
    return _storage.deleteAll();
  }

  Future<Map<String, String>> readAll() {
    return _storage.readAll();
  }
}
