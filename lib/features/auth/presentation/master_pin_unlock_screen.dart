import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/auth/domain/pin_auth_service.dart';
import 'package:workledger/features/auth/domain/pin_validator.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

class MasterPinUnlockScreen extends ConsumerStatefulWidget {
  const MasterPinUnlockScreen({super.key});

  @override
  ConsumerState<MasterPinUnlockScreen> createState() =>
      _MasterPinUnlockScreenState();
}

class _MasterPinUnlockScreenState
    extends ConsumerState<MasterPinUnlockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pinController = TextEditingController();
  final _validator = const PinValidator();
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.masterPinUnlockTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            Text(
              l10n.masterPinUnlockSubtitle,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: l10n.pinLabel,
                border: const OutlineInputBorder(),
                errorText: _error,
              ),
              validator: (value) {
                final pin = value?.trim() ?? '';
                if (!_validator.isValid(pin)) {
                  return l10n.pinInvalid;
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _loading ? null : () => _unlock(context),
              child: _loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.unlockLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _unlock(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    final pin = _pinController.text.trim();
    final auth = ref.read(masterPinAuthProvider);

    try {
      final result = await auth.verifyPin(pin);
      if (!mounted) {
        return;
      }

      if (result.status == PinCheckStatus.success) {
        ref.read(masterUnlockedProvider.notifier).state = true;
        ref.read(sessionLockManagerProvider).unlock();
        final profileService = ref.read(profileRegistryServiceProvider);
        final activeProfile = await profileService.watchActiveProfile().first;
        if (activeProfile != null) {
          context.go(AppRoutes.dashboard);
        } else {
          context.go(AppRoutes.profileList);
        }
        return;
      }

      if (result.status == PinCheckStatus.notSet) {
        context.go(AppRoutes.masterPinSetup);
        return;
      }

      if (result.status == PinCheckStatus.locked) {
        final remaining = result.lockoutState
            .remainingLockout(DateTime.now())
            ?.inSeconds;
        setState(() {
          _error = remaining == null
              ? l10n.pinLocked
              : l10n.pinLockedWithTime(remaining);
        });
        return;
      }

      setState(() {
        _error = l10n.pinInvalid;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _error = l10n.pinVerifyFailed;
      });
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }
}
