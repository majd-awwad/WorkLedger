import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';

class AuthGateState {
  const AuthGateState({
    required this.masterPinSet,
    required this.hasProfiles,
    required this.hasActiveProfile,
  });

  final bool masterPinSet;
  final bool hasProfiles;
  final bool hasActiveProfile;
}

final authGateStateProvider = FutureProvider<AuthGateState>((ref) async {
  final pinAuth = ref.watch(masterPinAuthProvider);
  final profileService = ref.watch(profileRegistryServiceProvider);

  final masterPinSet = await pinAuth.isPinSet();
  final profiles = await profileService.watchAllProfiles().first;
  final activeProfile = await profileService.watchActiveProfile().first;

  return AuthGateState(
    masterPinSet: masterPinSet,
    hasProfiles: profiles.isNotEmpty,
    hasActiveProfile: activeProfile != null,
  );
});

class AuthGateScreen extends ConsumerWidget {
  const AuthGateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authGateStateProvider);

    return state.when(
      data: (value) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;

          ref.read(masterUnlockedProvider.notifier).state = false;

          if (!value.masterPinSet) {
            context.go(AppRoutes.masterPinSetup);
            return;
          }

          if (!value.hasProfiles) {
            context.go(AppRoutes.profileCreate);
            return;
          }

          context.go(AppRoutes.masterPinUnlock);
        });

        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
