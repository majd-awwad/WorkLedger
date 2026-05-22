import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/auth/domain/pin_validator.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

class MasterPinSetupScreen extends ConsumerStatefulWidget {
  const MasterPinSetupScreen({super.key});

  @override
  ConsumerState<MasterPinSetupScreen> createState() =>
      _MasterPinSetupScreenState();
}

class _MasterPinSetupScreenState extends ConsumerState<MasterPinSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  final _validator = const PinValidator();
  bool _saving = false;

  @override
  void dispose() {
    _pinController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.masterPinSetupTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            Text(
              l10n.masterPinSetupSubtitle,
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
              ),
              validator: (value) {
                final pin = value?.trim() ?? '';
                if (!_validator.isValid(pin)) {
                  return l10n.pinInvalid;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _confirmController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: l10n.pinConfirmLabel,
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                final pin = value?.trim() ?? '';
                if (!_validator.isValid(pin)) {
                  return l10n.pinInvalid;
                }
                if (pin != _pinController.text.trim()) {
                  return l10n.pinMismatch;
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : () => _savePin(context),
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.continueLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _savePin(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _saving = true);
    final pin = _pinController.text.trim();

    try {
      await ref.read(masterPinAuthProvider).setPin(pin);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.masterPinSaved)),
      );
      context.go(AppRoutes.profileCreate);
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.pinSaveFailed)),
      );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
