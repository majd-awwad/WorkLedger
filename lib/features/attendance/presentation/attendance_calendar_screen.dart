import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/attendance/domain/attendance_calendar_service.dart';
import 'package:workledger/features/attendance/presentation/attendance_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

class AttendanceCalendarScreen extends ConsumerWidget {
  const AttendanceCalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final activeProfile = ref.watch(attendanceActiveProfileProvider);
    final month = ref.watch(attendanceMonthProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.attendanceCalendarTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            tooltip: 'Previous month',
            onPressed: () => ref.read(attendanceMonthProvider.notifier).update((m) => DateTime(m.year, m.month - 1)),
          ),
          GestureDetector(
            onTap: () => ref.read(attendanceMonthProvider.notifier).update((_) => DateTime.now()),
            child: Text(DateFormat.yMMM().format(month), style: Theme.of(context).textTheme.titleSmall),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            tooltip: 'Next month',
            onPressed: () => ref.read(attendanceMonthProvider.notifier).update((m) => DateTime(m.year, m.month + 1)),
          ),
          IconButton(
            icon: const Icon(Icons.flash_on_outlined),
            tooltip: l10n.quickAddAttendanceTitle,
            onPressed: () => context.push(AppRoutes.attendanceQuickAdd),
          ),
        ],
      ),
      body: activeProfile.when(
        data: (profile) {
          if (profile == null) {
            return Center(child: Text(l10n.attendanceNoProfile));
          }

          final daysState = ref.watch(attendanceCalendarDaysProvider);
          return daysState.when(
            data: (days) => _CalendarBody(days: days, month: month),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => Center(child: Text(l10n.attendanceLoadError)),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(child: Text(l10n.attendanceLoadError)),
      ),
    );
  }

}

class _CalendarBody extends StatelessWidget {
  const _CalendarBody({
    required this.days,
    required this.month,
  });

  final List<CalendarDayEntry> days;
  final DateTime month;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final locale = Localizations.localeOf(context).toString();
    final weekdayLabels = _weekdayLabels(locale);
    final dayMap = {for (final day in days) day.date.day: day};

    final totalDays = _daysInMonth(month.year, month.month);
    final firstWeekday = DateTime(month.year, month.month, 1).weekday;
    final leadingEmpty =
        (firstWeekday - DateTime.monday + DateTime.daysPerWeek) %
            DateTime.daysPerWeek;
    final totalCells = leadingEmpty + totalDays;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weekdayLabels
                .map(
                  (label) => Expanded(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: totalCells,
            itemBuilder: (context, index) {
              if (index < leadingEmpty) {
                return const SizedBox.shrink();
              }

              final dayNumber = index - leadingEmpty + 1;
              final entry = dayMap[dayNumber];
              final date = DateTime(month.year, month.month, dayNumber);
              return _CalendarCell(
                date: date,
                entry: entry,
                isToday: date == today,
              );
            },
          ),
        ),
      ],
    );
  }

  List<String> _weekdayLabels(String locale) {
    final base = DateTime(2024, 1, 1); // Monday
    return List<String>.generate(
      DateTime.daysPerWeek,
      (index) => DateFormat.E(locale).format(base.add(Duration(days: index))),
    );
  }

  int _daysInMonth(int year, int month) {
    final start = DateTime(year, month, 1);
    final next = month == 12 ? DateTime(year + 1, 1, 1) : DateTime(year, month + 1, 1);
    return next.difference(start).inDays;
  }
}

class _CalendarCell extends StatelessWidget {
  const _CalendarCell({
    required this.date,
    required this.entry,
    this.isToday = false,
  });

  final DateTime date;
  final CalendarDayEntry? entry;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _attendanceColor(theme, entry?.attendanceType);
    final textColor = entry == null
        ? theme.colorScheme.onSurface
        : theme.colorScheme.onPrimaryContainer;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => context.push(_dayRoute(date)),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: isToday
              ? Border.all(color: theme.colorScheme.primary, width: 2)
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          '${date.day}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: textColor,
            fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Color _attendanceColor(ThemeData theme, AttendanceType? type) {
    if (type == null) {
      return theme.colorScheme.surfaceContainerHighest;
    }

    switch (type) {
      case AttendanceType.fullTime:
        return theme.colorScheme.primaryContainer;
      case AttendanceType.halfDay:
        return theme.colorScheme.secondaryContainer;
      case AttendanceType.freelance:
        return theme.colorScheme.tertiaryContainer;
      case AttendanceType.field:
        return theme.colorScheme.surfaceVariant;
      case AttendanceType.vacation:
        return theme.colorScheme.primary.withValues(alpha: 0.16);
      case AttendanceType.sick:
        return theme.colorScheme.error.withValues(alpha: 0.16);
      case AttendanceType.absent:
        return theme.colorScheme.errorContainer;
    }
  }

  String _dayRoute(DateTime date) {
    final formatted = DateFormat('yyyy-MM-dd').format(date);
    return '${AppRoutes.attendanceDay}/$formatted';
  }
}
