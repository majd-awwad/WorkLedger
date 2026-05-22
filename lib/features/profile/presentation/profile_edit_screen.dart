import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/core/database/database_paths.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/features/auth/domain/biometric_auth_service.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/features/profile/presentation/wage_history_providers.dart';
import 'package:workledger/gen/app_localizations.dart';
import 'package:workledger/shared/widgets/profile_avatar.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  const ProfileEditScreen({super.key, required this.profileId});

  final int profileId;

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _currencyController = TextEditingController();
  final _workingDaysController = TextEditingController();
  final _standardHoursController = TextEditingController();
  final _overtimeRateController = TextEditingController();
  final _picker = ImagePicker();

  bool _biometricEnabled = false;
  bool _fridayPaid = false;
  bool _overtimeEnabled = false;
  bool _paidVacation = true;
  bool _paidSick = true;
  DateTime? _joinDate;
  File? _photoFile;
  bool _loading = true;
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _currencyController.dispose();
    _workingDaysController.dispose();
    _standardHoursController.dispose();
    _overtimeRateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    _loadProfile();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.dashboard);
            }
          },
        ),
        title: Text(l10n.profileEditTitle),
        actions: [
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    height: 20, width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.saveLabel),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: _pickPhoto,
                      onLongPress: _photoFile != null ? _removePhoto : null,
                      child: Stack(
                        children: [
                          _photoFile != null
                              ? ProfileAvatar(
                                  profile: ProfilesRegistryData(
                                    id: widget.profileId,
                                    fullName: _nameController.text.isNotEmpty ? _nameController.text : '?',
                                    photoPath: _photoFile!.path,
                                    pinHash: '',
                                    biometricEnabled: false,
                                    active: false,
                                    workingDaysPerMonth: 30,
                                    standardHours: 8,
                                    fridayPaid: false,
                                    overtimeEnabled: false,
                                    overtimeRatePercent: 150,
                                    defaultCurrency: 'ILS',
                                    paidVacation: true,
                                    paidSick: true,
                                    createdAt: DateTime.now(),
                                    updatedAt: DateTime.now(),
                                  ),
                                  radius: 52,
                                  onRemove: _removePhoto,
                                )
                              : CircleAvatar(
                                  radius: 52,
                                  backgroundColor: theme.colorScheme.primaryContainer,
                                  child: Icon(Icons.person, size: 52, color: theme.colorScheme.onPrimaryContainer),
                                ),
                          Positioned(
                            bottom: 0, right: 0,
                            child: Container(
                              width: 32, height: 32,
                              decoration: BoxDecoration(color: theme.colorScheme.primary, shape: BoxShape.circle),
                              child: Icon(Icons.camera_alt_outlined, size: 18, color: theme.colorScheme.onPrimary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _SectionHeader(title: 'Basic Info', icon: Icons.person_outlined, theme: theme),
                  _SettingsCard(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            textDirection: Directionality.of(context),
                            decoration: InputDecoration(
                              labelText: l10n.profileNameLabel,
                              border: const OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if ((value ?? '').trim().isEmpty) {
                                return l10n.profileNameInvalid;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          InkWell(
                            onTap: _pickJoinDate,
                            borderRadius: BorderRadius.circular(12),
                            child: InputDecorator(
                              decoration: InputDecoration(
                                labelText: l10n.profileJoinDate,
                                border: const OutlineInputBorder(),
                                suffixIcon: const Icon(Icons.calendar_today_outlined),
                              ),
                              child: Text(
                                _joinDate != null
                                    ? DateFormat.yMMMd().format(_joinDate!)
                                    : 'Not set',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  _SectionHeader(title: l10n.settingsSecurity, icon: Icons.lock_outlined, theme: theme),
                  _SettingsCard(
                    child: Column(
                      children: [
                        SwitchListTile(
                          value: _biometricEnabled,
                          onChanged: (v) => _toggleBiometric(v),
                          title: Text(l10n.settingsBiometric),
                          secondary: Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.fingerprint_outlined, color: theme.colorScheme.onPrimaryContainer, size: 22),
                          ),
                        ),
                        const Divider(height: 1, indent: 72),
                        ListTile(
                          leading: Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.pin_outlined, color: theme.colorScheme.onPrimaryContainer, size: 22),
                          ),
                          title: Text(l10n.settingsChangePin),
                          trailing: const Icon(Icons.chevron_right, size: 20),
                          onTap: () => _changePin(context),
                        ),
                      ],
                    ),
                  ),
                  _SectionHeader(title: l10n.profileWageTitle, icon: Icons.attach_money_outlined, theme: theme),
                  _SettingsCard(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextFormField(
                            controller: _currencyController,
                            textInputAction: TextInputAction.next,
                            textDirection: Directionality.of(context),
                            decoration: InputDecoration(
                              labelText: l10n.profileCurrency,
                              border: const OutlineInputBorder(),
                              helperText: 'e.g. SAR, USD, ILS',
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _workingDaysController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: l10n.settingsWorkingDays,
                                    border: const OutlineInputBorder(),
                                  ),
                                  validator: (v) {
                                    final n = int.tryParse(v ?? '');
                                    if (n == null || n < 1 || n > 31) return '1-31';
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: TextFormField(
                                  controller: _standardHoursController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText: l10n.settingsStandardHours,
                                    border: const OutlineInputBorder(),
                                  ),
                                  validator: (v) {
                                    final n = int.tryParse(v ?? '');
                                    if (n == null || n < 1 || n > 24) return '1-24';
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  _SectionHeader(title: 'Toggles', icon: Icons.toggle_off_outlined, theme: theme),
                  _SettingsCard(
                    child: Column(
                      children: [
                        SwitchListTile(
                          value: _fridayPaid,
                          onChanged: (v) => setState(() => _fridayPaid = v),
                          title: Text(l10n.profileFridayPaid),
                          secondary: _iconContainer(theme, Icons.calendar_today_outlined),
                        ),
                        const Divider(height: 1, indent: 72),
                        SwitchListTile(
                          value: _overtimeEnabled,
                          onChanged: (v) => setState(() => _overtimeEnabled = v),
                          title: Text(l10n.profileOvertimeEnabled),
                          secondary: _iconContainer(theme, Icons.timer_outlined),
                        ),
                        if (_overtimeEnabled) ...[
                          const Divider(height: 1, indent: 72),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            child: TextFormField(
                              controller: _overtimeRateController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: l10n.profileOvertimeRate,
                                border: const OutlineInputBorder(),
                                suffixText: '%',
                              ),
                              validator: (v) {
                                if (!_overtimeEnabled) return null;
                                final n = int.tryParse(v ?? '');
                                if (n == null || n < 100 || n > 300) return '100-300';
                                return null;
                              },
                            ),
                          ),
                        ],
                        const Divider(height: 1, indent: 72),
                        SwitchListTile(
                          value: _paidVacation,
                          onChanged: (v) => setState(() => _paidVacation = v),
                          title: Text(l10n.profilePaidVacation),
                          secondary: _iconContainer(theme, Icons.beach_access_outlined),
                        ),
                        const Divider(height: 1, indent: 72),
                        SwitchListTile(
                          value: _paidSick,
                          onChanged: (v) => setState(() => _paidSick = v),
                          title: Text(l10n.profilePaidSick),
                          secondary: _iconContainer(theme, Icons.medical_services_outlined),
                        ),
                      ],
                    ),
                  ),
                  _buildWageHistorySection(theme),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: const Icon(Icons.check),
                    label: Text(l10n.profileEditTitle),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _saving ? null : _confirmDeleteProfile,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Delete Profile'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(color: theme.colorScheme.error),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _iconContainer(ThemeData theme, IconData icon) {
    return Container(
      width: 44, height: 44,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: theme.colorScheme.onPrimaryContainer, size: 22),
    );
  }

  Future<void> _loadProfile() async {
    if (!_loading) return;
    final service = ref.read(profileRegistryServiceProvider);
    final profile = await service.fetchProfile(widget.profileId);
    if (profile == null || !mounted) {
      if (mounted) setState(() => _loading = false);
      return;
    }

    _nameController.text = profile.fullName;
    _currencyController.text = profile.defaultCurrency;
    _workingDaysController.text = profile.workingDaysPerMonth.toString();
    _standardHoursController.text = profile.standardHours.toString();
    _overtimeRateController.text = profile.overtimeRatePercent.toString();

    setState(() {
      _biometricEnabled = profile.biometricEnabled;
      _fridayPaid = profile.fridayPaid;
      _overtimeEnabled = profile.overtimeEnabled;
      _paidVacation = profile.paidVacation;
      _paidSick = profile.paidSick;
      _joinDate = profile.joinDate;
      _photoFile = profile.photoPath != null ? File(profile.photoPath!) : null;
      _loading = false;
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _saving = true);

    try {
      final repo = ref.read(profileRegistryRepositoryProvider);
      final current = await repo.fetchProfile(widget.profileId);
      if (current == null) throw StateError('Profile not found');

      final updated = current.copyWith(
        fullName: _nameController.text.trim(),
        photoPath: _photoFile != null ? Value<String?>(_photoFile!.path) : const Value.absent(),
        biometricEnabled: _biometricEnabled,
        defaultCurrency: _currencyController.text.trim().isNotEmpty
            ? _currencyController.text.trim().toUpperCase()
            : 'ILS',
        workingDaysPerMonth: int.tryParse(_workingDaysController.text) ?? 30,
        standardHours: int.tryParse(_standardHoursController.text) ?? 8,
        fridayPaid: _fridayPaid,
        overtimeEnabled: _overtimeEnabled,
        overtimeRatePercent: int.tryParse(_overtimeRateController.text) ?? (_overtimeEnabled ? 150 : 100),
        paidVacation: _paidVacation,
        paidSick: _paidSick,
        joinDate: _joinDate != null ? Value<DateTime?>(_joinDate!) : const Value.absent(),
      );
      await repo.updateProfile(updated);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).profileEditSuccess)),
      );
      context.pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).profileEditFailed)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _confirmDeleteProfile() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Profile'),
        content: const Text('This will permanently delete this profile and all its data. This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _saving = true);
    try {
      final service = ref.read(profileRegistryServiceProvider);
      await service.deleteProfile(widget.profileId);

      final dbPath = await DatabasePaths.profileDbPath(widget.profileId);
      final file = File(dbPath);
      if (await file.exists()) {
        await file.delete();
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile deleted')),
      );
      context.go(AppRoutes.dashboard);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Delete failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _toggleBiometric(bool value) async {
    final l10n = AppLocalizations.of(context);
    if (!value) {
      setState(() => _biometricEnabled = false);
      return;
    }

    final service = ref.read(biometricAuthProvider);
    final availability = await service.checkAvailability();

    if (!mounted) return;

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

    final authorized = await service.authenticate(
      reason: l10n.biometricPromptReason,
    );
    if (!mounted) return;

    if (authorized) {
      setState(() => _biometricEnabled = true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.biometricAuthFailed)),
      );
    }
  }

  Future<void> _changePin(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final pinController = TextEditingController();
    final confirmController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l10n.settingsChangePin),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: pinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: l10n.profilePinLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: confirmController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: l10n.profilePinConfirmLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.cancelLabel),
            ),
            FilledButton(
              onPressed: () async {
                final pin = pinController.text.trim();
                final confirm = confirmController.text.trim();
                if (pin.length < 4 || pin.length > 6) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text(l10n.pinInvalid)),
                  );
                  return;
                }
                if (pin != confirm) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text(l10n.pinMismatch)),
                  );
                  return;
                }
                final hasher = ref.read(pinHasherProvider);
                final hash = await hasher.hashPin(pin);
                final service = ref.read(profileRegistryServiceProvider);
                await service.updateProfile(ProfileUpdateInput(
                  id: widget.profileId,
                  pinHash: hash,
                ));
                if (!ctx.mounted) return;
                Navigator.of(ctx).pop(true);
              },
              child: Text(l10n.saveLabel),
            ),
          ],
        );
      },
    );

    pinController.dispose();
    confirmController.dispose();

    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.masterPinSaved)),
      );
    }
  }

  void _removePhoto() {
    setState(() => _photoFile = null);
  }

  Future<void> _pickJoinDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _joinDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() => _joinDate = date);
    }
  }

  Future<void> _pickPhoto() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 512, maxHeight: 512);
    if (picked != null) {
      setState(() => _photoFile = File(picked.path));
    }
  }

  Widget _buildWageHistorySection(ThemeData theme) {
    final wageHistory = ref.watch(wageHistoryListProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title: 'Hourly Rate / Wage', icon: Icons.attach_money_outlined, theme: theme),
        _SettingsCard(
          child: wageHistory.when(
            data: (records) {
              if (records.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text('No wage set yet', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _addWageRecord,
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Set your rate'),
                      ),
                    ],
                  ),
                );
              }
              final latest = records.first;
              return Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Text('Current Rate', style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
                        const SizedBox(height: 4),
                        Text(CurrencyHelpers.formatMinorUnits(latest.wageAmountMinor, currencyCode: latest.currency),
                            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.onPrimaryContainer)),
                        Text('/${latest.wageType.name}', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
                      ],
                    ),
                  ),
                  if (records.length > 1) ...[
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                      child: Text('History', style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    ),
                    for (int i = 1; i < records.length; i++) ...[
                      ListTile(
                        dense: true,
                        title: Text('${records[i].wageType.name} - ${CurrencyHelpers.formatMinorUnits(records[i].wageAmountMinor, currencyCode: records[i].currency)}', style: const TextStyle(fontSize: 13)),
                        subtitle: Text('${DateFormat.yMd().format(records[i].effectiveDate)} - ${records[i].endDate != null ? DateFormat.yMd().format(records[i].endDate!) : 'Present'}', style: const TextStyle(fontSize: 11)),
                      ),
                      if (i < records.length - 1) const Divider(height: 1, indent: 72),
                    ],
                  ],
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _addWageRecord,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Update Rate'),
                  ),
                  const SizedBox(height: 8),
                ],
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error: $e'),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _addWageRecord() async {
    final wageTypeCtrls = ['daily', 'hourly', 'monthly'];
    final typeCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final currencyCtrl = TextEditingController(text: _currencyController.text.trim().isNotEmpty
        ? _currencyController.text.trim().toUpperCase()
        : 'ILS');
    final dateCtrl = TextEditingController(
      text: DateFormat('yyyy-MM-dd').format(DateTime.now()),
    );
    String? selectedType = wageTypeCtrls.first;

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Wage Record'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedType,
                decoration: const InputDecoration(
                  labelText: 'Wage type',
                  border: OutlineInputBorder(),
                ),
                items: wageTypeCtrls.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (v) => selectedType = v,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Amount', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: currencyCtrl,
                textDirection: Directionality.of(ctx),
                decoration: const InputDecoration(labelText: 'Currency', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dateCtrl,
                textDirection: Directionality.of(ctx),
                decoration: const InputDecoration(labelText: 'Effective date (yyyy-MM-dd)', border: OutlineInputBorder()),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Save')),
        ],
      ),
    );

    typeCtrl.dispose();
    amountCtrl.dispose();
    currencyCtrl.dispose();
    dateCtrl.dispose();

    if (result != true) return;

    final amountMinor = (double.tryParse(amountCtrl.text.trim()) ?? 0) * 100;
    final effectiveDate = DateTime.tryParse(dateCtrl.text.trim()) ?? DateTime.now();

    try {
      final service = ref.read(wageHistoryServiceProvider);
      if (service == null) return;
      final wageType = WageType.values.firstWhere((wt) => wt.name == selectedType);
      await service.recordWageChange(
        wageType: wageType,
        wageAmountMinor: amountMinor.round(),
        currency: currencyCtrl.text.trim().toUpperCase(),
        effectiveDate: effectiveDate,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add wage record: $e')),
      );
    }
  }
}

// Reuse the same section/card style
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
