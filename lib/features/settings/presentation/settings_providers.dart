import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/services/notification_settings.dart';
import 'package:workledger/core/services/secure_storage_keys.dart';
import 'package:workledger/core/services/secure_storage_service.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/features/settings/data/app_settings_repository.dart';

final notificationSettingsProvider = FutureProvider<NotificationSettings>((ref) async {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) throw Exception('No active profile');
  final store = NotificationSettingsStore(
    DriftAppSettingsRepository(db.appSettingsDao),
  );
  return store.fetch();
});

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier(ref.watch(secureStorageServiceProvider));
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier(this._storage) : super(const Locale('ar')) {
    _load();
  }

  final SecureStorageService _storage;

  Future<void> _load() async {
    final code = await _storage.read(SecureStorageKeys.locale);
    if (code != null && code.isNotEmpty) {
      state = Locale(code);
    }
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await _storage.write(key: SecureStorageKeys.locale, value: locale.languageCode);
  }
}
