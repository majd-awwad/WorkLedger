import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/core/constants/theme_provider.dart';
import 'package:workledger/core/database/master_database.dart';
import 'package:workledger/core/services/notification_settings.dart';
import 'package:workledger/features/auth/domain/biometric_auth_service.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/features/settings/data/app_settings_repository.dart';
import 'package:workledger/features/settings/presentation/settings_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  NotificationSettings? _pendingSettings;

  @override
  Widget build(BuildContext context) {
    ref.listen(notificationSettingsProvider, (prev, next) {
      next.whenData((s) {
        if (_pendingSettings == null) {
          setState(() => _pendingSettings = s);
        }
      });
    });

    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final localeState = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);
    final notifAsync = ref.watch(notificationSettingsProvider);
    ref.watch(activeProfileStreamProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _SectionHeader(title: l10n.settingsLanguage, icon: Icons.language_outlined, theme: theme),
          _SettingsCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SegmentedButton<Locale>(
                segments: [
                  ButtonSegment(value: const Locale('ar'), label: Text(l10n.settingsLanguageArabic)),
                  ButtonSegment(value: const Locale('en'), label: Text(l10n.settingsLanguageEnglish)),
                ],
                selected: {localeState},
                onSelectionChanged: (set) {
                  ref.read(localeProvider.notifier).setLocale(set.first);
                },
              ),
            ),
          ),
          _SectionHeader(title: l10n.settingsTheme, icon: Icons.palette_outlined, theme: theme),
          _SettingsCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SegmentedButton<ThemeMode>(
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text(l10n.settingsThemeSystem),
                    icon: const Icon(Icons.brightness_auto_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text(l10n.settingsThemeLight),
                    icon: const Icon(Icons.light_mode_outlined),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text(l10n.settingsThemeDark),
                    icon: const Icon(Icons.dark_mode_outlined),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (set) {
                  ref.read(themeModeProvider.notifier).state = set.first;
                },
              ),
            ),
          ),
          _SectionHeader(title: l10n.settingsSecurity, icon: Icons.lock_outlined, theme: theme),
          _SettingsCard(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.pin_outlined,
                  title: l10n.settingsChangePin,
                  onTap: () => context.push(AppRoutes.masterPinSetup),
                ),
                const Divider(height: 1, indent: 72),
                _BiometricTile(l10n: l10n),
              ],
            ),
          ),
          _SectionHeader(title: l10n.settingsNotifications, icon: Icons.notifications_outlined, theme: theme),
          _SettingsCard(
            child: notifAsync.when(
              data: (settings) {
                final pending = _pendingSettings ?? settings;
                return Column(
                  children: [
                    _NotificationTile(
                      icon: Icons.calendar_today_outlined,
                      title: l10n.settingsAttendanceReminder,
                      value: pending.attendanceReminderEnabled,
                      subtitle: '${pending.attendanceReminderHour.toString().padLeft(2, '0')}:${pending.attendanceReminderMinute.toString().padLeft(2, '0')}',
                      onChanged: (v) => _updateNotif(pending.copyWith(attendanceReminderEnabled: v)),
                      onDetailsTap: () => _pickAttendanceTime(pending),
                    ),
                    const Divider(height: 1, indent: 72),
                    _NotificationTile(
                      icon: Icons.monetization_on_outlined,
                      title: l10n.settingsSalaryReminder,
                      value: pending.salaryReminderEnabled,
                      subtitle: 'Day ${pending.salaryReminderDay}',
                      onChanged: (v) => _updateNotif(pending.copyWith(salaryReminderEnabled: v)),
                      onDetailsTap: () => _pickSalaryDay(pending),
                    ),
                    const Divider(height: 1, indent: 72),
                    _NotificationTile(
                      icon: Icons.warning_amber_outlined,
                      title: l10n.settingsDebtAlert,
                      value: pending.debtAlertEnabled,
                      onChanged: (v) => _updateNotif(pending.copyWith(debtAlertEnabled: v)),
                    ),
                    const Divider(height: 1, indent: 72),
                    _NotificationTile(
                      icon: Icons.report_problem_outlined,
                      title: l10n.settingsMissingEntriesAlert,
                      value: pending.missingEntriesAlertEnabled,
                      onChanged: (v) => _updateNotif(pending.copyWith(missingEntriesAlertEnabled: v)),
                    ),
                  ],
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (_, __) => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: Text('Unable to load notification settings')),
              ),
            ),
          ),
          _SectionHeader(title: l10n.settingsDefaults, icon: Icons.tune_outlined, theme: theme),
          _SettingsCard(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.currency_exchange_outlined,
                  title: l10n.settingsDefaultCurrency,
                  subtitle: _profileCurrency,
                  onTap: () => _navigateToProfileEdit(context),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.access_time_outlined,
                  title: l10n.settingsStandardHours,
                  subtitle: '$_profileStdHours hr',
                  onTap: () => _navigateToProfileEdit(context),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.calendar_view_month_outlined,
                  title: l10n.settingsWorkingDays,
                  subtitle: '$_profileWorkDays days',
                  onTap: () => _navigateToProfileEdit(context),
                ),
              ],
            ),
          ),
          _SectionHeader(title: 'Data', icon: Icons.storage_outlined, theme: theme),
          _SettingsCard(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.archive_outlined,
                  title: l10n.settingsArchive,
                  subtitle: l10n.settingsArchiveDescription,
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => context.push(AppRoutes.archive),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.file_upload_outlined,
                  title: l10n.settingsExportBackup,
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => context.push(AppRoutes.backup, extra: 'export'),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.file_download_outlined,
                  title: l10n.settingsImportBackup,
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => context.push(AppRoutes.backup, extra: 'import'),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.history_outlined,
                  title: 'Audit Log',
                  subtitle: 'View change history',
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => context.push(AppRoutes.auditLog),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.summarize_outlined,
                  title: 'Monthly Summaries',
                  subtitle: 'View saved monthly totals',
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => context.push(AppRoutes.monthlySummaries),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ProfilesRegistryData? get _profile => ref.read(activeProfileStreamProvider).valueOrNull;
  String get _profileCurrency => _profile?.defaultCurrency ?? 'ILS';
  int get _profileStdHours => _profile?.standardHours ?? 8;
  int get _profileWorkDays => _profile?.workingDaysPerMonth ?? 26;

  void _navigateToProfileEdit(BuildContext context) {
    final id = _profile?.id;
    if (id != null) {
      context.push('/profiles/edit/$id');
    } else {
      context.push(AppRoutes.profileCreate);
    }
  }

  Future<void> _updateNotif(NotificationSettings updated) async {
    setState(() => _pendingSettings = updated);
    final db = ref.read(activeProfileDatabaseProvider);
    if (db == null) return;
    final store = NotificationSettingsStore(
      DriftAppSettingsRepository(db.appSettingsDao),
    );
    await store.save(updated);
    ref.invalidate(notificationSettingsProvider);
  }

  Future<void> _pickAttendanceTime(NotificationSettings pending) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: pending.attendanceReminderHour,
        minute: pending.attendanceReminderMinute,
      ),
    );
    if (time == null) return;
    await _updateNotif(pending.copyWith(
      attendanceReminderHour: time.hour,
      attendanceReminderMinute: time.minute,
    ));
  }

  Future<void> _pickSalaryDay(NotificationSettings pending) async {
    final day = await showDialog<int>(
      context: context,
      builder: (context) {
        var selected = pending.salaryReminderDay;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Salary reminder day'),
              content: SizedBox(
                width: 280,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Select the day of the month:'),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: List.generate(28, (i) {
                        final day = i + 1;
                        return ChoiceChip(
                          label: Text('$day'),
                          selected: selected == day,
                          onSelected: (_) {
                            setState(() => selected = day);
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(AppLocalizations.of(context).cancelLabel),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(selected),
                  child: Text(AppLocalizations.of(context).saveLabel),
                ),
              ],
            );
          },
        );
      },
    );
    if (day == null) return;
    await _updateNotif(pending.copyWith(salaryReminderDay: day));
  }
}

// --- Shared widgets ---

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon, required this.theme});
  final String title;
  final IconData icon;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 24, 4, 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: theme.colorScheme.onPrimaryContainer, size: 22),
      ),
      title: Text(title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle!, style: theme.textTheme.bodySmall) : null,
      trailing: trailing ?? const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.icon,
    required this.title,
    required this.value,
    this.subtitle,
    this.onChanged,
    this.onDetailsTap,
  });

  final IconData icon;
  final String title;
  final bool value;
  final String? subtitle;
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onDetailsTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: theme.colorScheme.onPrimaryContainer, size: 22),
      ),
      title: Text(title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle!, style: theme.textTheme.bodySmall) : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (subtitle != null && onDetailsTap != null)
            GestureDetector(
              onTap: onDetailsTap,
              child: Icon(Icons.edit_outlined, size: 18, color: theme.colorScheme.primary),
            ),
          const SizedBox(width: 8),
          Switch.adaptive(value: value, onChanged: onChanged),
        ],
      ),
      onTap: () => onChanged?.call(!value),
    );
  }
}

class _BiometricTile extends ConsumerWidget {
  const _BiometricTile({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profileAsync = ref.watch(activeProfileStreamProvider);
    final profile = profileAsync.valueOrNull;

    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.fingerprint_outlined, color: theme.colorScheme.onPrimaryContainer, size: 22),
      ),
      title: Text(l10n.settingsBiometric, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
      trailing: Switch.adaptive(
        value: profile?.biometricEnabled ?? false,
        onChanged: profile == null
            ? null
            : (value) async {
                if (!value) {
                  await ref.read(profileRegistryServiceProvider).updateProfile(
                    ProfileUpdateInput(id: profile.id, biometricEnabled: false),
                  );
                  return;
                }
                final bio = ref.read(biometricAuthProvider);
                final availability = await bio.checkAvailability();
                if (!context.mounted) return;
                if (availability != BiometricAvailability.available) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        availability == BiometricAvailability.notSupported
                            ? l10n.biometricNotSupported
                            : l10n.biometricNotEnrolled,
                      ),
                    ),
                  );
                  return;
                }
                final authorized = await bio.authenticate(reason: l10n.biometricPromptReason);
                if (!context.mounted) return;
                if (authorized) {
                  await ref.read(profileRegistryServiceProvider).updateProfile(
                    ProfileUpdateInput(id: profile.id, biometricEnabled: true),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.biometricAuthFailed)),
                  );
                }
              },
      ),
    );
  }
}
