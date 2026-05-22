import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/auth/domain/biometric_auth_service.dart';
import 'package:workledger/features/auth/domain/pin_validator.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/features/profile/domain/profile_registry_service.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/gen/app_localizations.dart';
import 'package:workledger/shared/widgets/profile_avatar.dart';

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon, required this.theme});
  final String title;
  final IconData icon;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(title, style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          )),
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

class ProfileCreateScreen extends ConsumerStatefulWidget {
  const ProfileCreateScreen({super.key});

  @override
  ConsumerState<ProfileCreateScreen> createState() => _ProfileCreateScreenState();
}

class _ProfileCreateScreenState extends ConsumerState<ProfileCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  final _currencyController = TextEditingController(text: 'ILS');
  final _workingDaysController = TextEditingController(text: '30');
  final _standardHoursController = TextEditingController(text: '8');
  final _overtimeRateController = TextEditingController(text: '150');
  final _pinValidator = const PinValidator();
  final _picker = ImagePicker();

  bool _biometricEnabled = false;
  bool _fridayPaid = false;
  bool _overtimeEnabled = false;
  bool _paidVacation = true;
  bool _paidSick = true;
  DateTime? _joinDate;
  File? _photoFile;
  bool _saving = false;
  bool _checkingBiometric = false;

  @override
  void dispose() {
    _nameController.dispose();
    _pinController.dispose();
    _confirmController.dispose();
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
        title: Text(l10n.profileCreateTitle),
      ),
      body: Form(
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
                              id: 0,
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
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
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
                          _joinDate != null ? DateFormat.yMMMd().format(_joinDate!) : 'Not set',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _SectionHeader(title: l10n.settingsSecurity, icon: Icons.lock_outlined, theme: theme),
            _SettingsCard(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _pinController,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      maxLength: 6,
                      decoration: InputDecoration(
                        labelText: l10n.profilePinLabel,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final pin = value?.trim() ?? '';
                        if (!_pinValidator.isValid(pin)) {
                          return l10n.pinInvalid;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _confirmController,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      maxLength: 6,
                      decoration: InputDecoration(
                        labelText: l10n.profilePinConfirmLabel,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final pin = value?.trim() ?? '';
                        if (!_pinValidator.isValid(pin)) {
                          return l10n.pinInvalid;
                        }
                        if (pin != _pinController.text.trim()) {
                          return l10n.pinMismatch;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      value: _biometricEnabled,
                      onChanged: _saving || _checkingBiometric
                          ? null
                          : (value) => _toggleBiometric(context, value),
                      title: Text(l10n.profileBiometricLabel),
                    ),
                  ],
                ),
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
                    const SizedBox(height: 8),
                    SwitchListTile(
                      value: _fridayPaid,
                      onChanged: (v) => setState(() => _fridayPaid = v),
                      title: Text(l10n.profileFridayPaid),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      value: _overtimeEnabled,
                      onChanged: (v) => setState(() => _overtimeEnabled = v),
                      title: Text(l10n.profileOvertimeEnabled),
                    ),
                    if (_overtimeEnabled) ...[
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _overtimeRateController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.profileOvertimeRate,
                          border: const OutlineInputBorder(),
                          suffixText: '%',
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    SwitchListTile(
                      value: _paidVacation,
                      onChanged: (v) => setState(() => _paidVacation = v),
                      title: Text(l10n.profilePaidVacation),
                    ),
                    SwitchListTile(
                      value: _paidSick,
                      onChanged: (v) => setState(() => _paidSick = v),
                      title: Text(l10n.profilePaidSick),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _createProfile,
              child: _saving
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(l10n.profileCreateAction),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickPhoto() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 512, maxHeight: 512);
    if (picked != null) {
      setState(() => _photoFile = File(picked.path));
    }
  }

  void _removePhoto() {
    setState(() => _photoFile = null);
  }

  Future<void> _pickJoinDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _joinDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _joinDate = picked);
    }
  }

  Future<void> _createProfile() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _saving = true);

    final name = _nameController.text.trim();
    final pin = _pinController.text.trim();
    final hasher = ref.read(pinHasherProvider);
    final service = ref.read(profileRegistryServiceProvider);

    try {
      final hash = await hasher.hashPin(pin);
      final id = await service.createProfile(
        ProfileCreateInput(
          fullName: name,
          pinHash: hash,
          biometricEnabled: _biometricEnabled,
          active: false,
          photoPath: _photoFile?.path,
          joinDate: _joinDate,
          defaultCurrency: _currencyController.text.trim().toUpperCase(),
          workingDaysPerMonth: int.tryParse(_workingDaysController.text.trim()) ?? 30,
          standardHours: int.tryParse(_standardHoursController.text.trim()) ?? 8,
          fridayPaid: _fridayPaid,
          overtimeEnabled: _overtimeEnabled,
          overtimeRatePercent: int.tryParse(_overtimeRateController.text.trim()) ?? 150,
          paidVacation: _paidVacation,
          paidSick: _paidSick,
        ),
      );

      await service.setActiveProfile(id);
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.profileCreateSuccess)),
      );
      context.go(AppRoutes.dashboard);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.profileCreateFailed)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _toggleBiometric(BuildContext context, bool value) async {
    final l10n = AppLocalizations.of(context);
    if (!value) {
      setState(() => _biometricEnabled = false);
      return;
    }

    setState(() => _checkingBiometric = true);
    final service = ref.read(biometricAuthProvider);

    try {
      final availability = await service.checkAvailability();
      if (!mounted) return;

      if (availability == BiometricAvailability.notSupported) {
        setState(() { _biometricEnabled = false; _checkingBiometric = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.biometricNotSupported)),
        );
        return;
      }

      if (availability == BiometricAvailability.notEnrolled) {
        setState(() { _biometricEnabled = false; _checkingBiometric = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.biometricNotEnrolled)),
        );
        return;
      }

      final authorized = await service.authenticate(reason: l10n.biometricPromptReason);
      if (!mounted) return;

      if (!authorized) {
        setState(() { _biometricEnabled = false; _checkingBiometric = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.biometricAuthFailed)),
        );
        return;
      }

      setState(() { _biometricEnabled = true; _checkingBiometric = false; });
    } catch (_) {
      if (!mounted) return;
      setState(() { _biometricEnabled = false; _checkingBiometric = false; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.biometricAuthFailed)),
      );
    }
  }
}
