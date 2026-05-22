import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/auth/presentation/auth_providers.dart';

class SessionGuard extends ConsumerStatefulWidget {
  const SessionGuard({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<SessionGuard> createState() => _SessionGuardState();
}

class _SessionGuardState extends ConsumerState<SessionGuard> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _checkLock());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _checkLock() {
    final manager = ref.read(sessionLockManagerProvider);
    if (manager.shouldLock() && !manager.isLocked) {
      manager.lock();
      if (mounted) {
        context.go(AppRoutes.masterPinUnlock);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
