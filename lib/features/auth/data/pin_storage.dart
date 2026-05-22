import 'package:workledger/core/services/secure_storage_keys.dart';
import 'package:workledger/core/services/secure_storage_service.dart';

abstract class PinStorage {
  Future<String?> readHash();
  Future<void> writeHash(String hash);
  Future<void> clear();
}

class SecureStoragePinStorage implements PinStorage {
  SecureStoragePinStorage({
    required SecureStorageService storage,
    this.key = SecureStorageKeys.pinHash,
  }) : _storage = storage;

  final SecureStorageService _storage;
  final String key;

  @override
  Future<String?> readHash() {
    return _storage.read(key);
  }

  @override
  Future<void> writeHash(String hash) {
    return _storage.write(key: key, value: hash);
  }

  @override
  Future<void> clear() {
    return _storage.delete(key);
  }
}
