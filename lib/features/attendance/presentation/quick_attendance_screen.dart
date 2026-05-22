import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/features/attendance/presentation/quick_attendance_controller.dart';
import 'package:workledger/gen/app_localizations.dart';

class QuickAttendanceScreen extends ConsumerWidget {
  const QuickAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final profileState = ref.watch(quickAddActiveProfileProvider);
    final controllerState = ref.watch(quickAttendanceControllerProvider);
    final isLoading = controllerState.isLoading;
    final today = DateFormat.MMMMd().format(DateTime.now());

    return Scaffold(
      appBar: AppBar(title: Text(l10n.quickAddAttendanceTitle)),
      body: profileState.when(
        data: (profile) {
          if (profile == null) {
            return Center(child: Text(l10n.quickAddAttendanceNoProfile));
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.person_outline_rounded,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.fullName,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            today,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Text(
                  l10n.quickAddAttendanceSubtitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: LinearProgressIndicator(),
                ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: AttendanceType.values.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final type = AttendanceType.values[index];
                    final (icon, containerColor, iconColor) = _typeVisual(type, theme);
                    return _AttendanceTypeCard(
                      type: type,
                      icon: icon,
                      containerColor: containerColor,
                      iconColor: iconColor,
                      label: _attendanceLabel(l10n, type),
                      enabled: !isLoading,
                      onTap: () => _handleTap(context, ref, type),
                    );
                  },
                ),
              ),
            ],
          );
        },
        loading: () => _buildLoading(context),
        error: (_, __) => Center(
          child: Text(l10n.quickAddAttendanceLoadError),
        ),
      ),
    );
  }

  Future<void> _handleTap(
    BuildContext context,
    WidgetRef ref,
    AttendanceType type,
  ) async {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(quickAttendanceControllerProvider.notifier);

    try {
      final result = await controller.addAttendance(type);
      if (!context.mounted) return;

      final message = result == QuickAddResult.created
          ? l10n.quickAddAttendanceSaved
          : l10n.quickAddAttendanceAlreadyExists;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.quickAddAttendanceActionFailed),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildLoading(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, __) => Container(
        height: 72,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  (IconData, Color, Color) _typeVisual(
    AttendanceType type,
    ThemeData theme,
  ) {
    switch (type) {
      case AttendanceType.fullTime:
        return (
          Icons.work_history_rounded,
          theme.colorScheme.primaryContainer,
          theme.colorScheme.onPrimaryContainer,
        );
      case AttendanceType.halfDay:
        return (
          Icons.wb_twilight_rounded,
          theme.colorScheme.secondaryContainer,
          theme.colorScheme.onSecondaryContainer,
        );
      case AttendanceType.freelance:
        return (
          Icons.handyman_rounded,
          theme.colorScheme.tertiaryContainer,
          theme.colorScheme.onTertiaryContainer,
        );
      case AttendanceType.field:
        return (
          Icons.travel_explore_rounded,
          theme.colorScheme.surfaceContainerHighest,
          theme.colorScheme.onSurfaceVariant,
        );
      case AttendanceType.vacation:
        return (
          Icons.beach_access_rounded,
          theme.colorScheme.primary.withValues(alpha: 0.12),
          theme.colorScheme.primary,
        );
      case AttendanceType.sick:
        return (
          Icons.sick_rounded,
          theme.colorScheme.error.withValues(alpha: 0.12),
          theme.colorScheme.error,
        );
      case AttendanceType.absent:
        return (
          Icons.block_rounded,
          theme.colorScheme.errorContainer,
          theme.colorScheme.onErrorContainer,
        );
    }
  }

  String _attendanceLabel(AppLocalizations l10n, AttendanceType type) {
    switch (type) {
      case AttendanceType.fullTime:
        return l10n.attendanceTypeFullTime;
      case AttendanceType.halfDay:
        return l10n.attendanceTypeHalfDay;
      case AttendanceType.freelance:
        return l10n.attendanceTypeFreelance;
      case AttendanceType.field:
        return l10n.attendanceTypeField;
      case AttendanceType.vacation:
        return l10n.attendanceTypeVacation;
      case AttendanceType.sick:
        return l10n.attendanceTypeSick;
      case AttendanceType.absent:
        return l10n.attendanceTypeAbsent;
    }
  }
}

class _AttendanceTypeCard extends StatelessWidget {
  const _AttendanceTypeCard({
    required this.type,
    required this.icon,
    required this.containerColor,
    required this.iconColor,
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  final AttendanceType type;
  final IconData icon;
  final Color containerColor;
  final Color iconColor;
  final String label;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: enabled ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
