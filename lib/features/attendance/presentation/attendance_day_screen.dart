import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_constants.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/features/attendance/domain/work_day_service.dart';
import 'package:workledger/features/attendance/presentation/attendance_providers.dart';
import 'package:workledger/gen/app_localizations.dart';
import 'package:workledger/shared/widgets/attachment_section.dart';

class AttendanceDayScreen extends ConsumerStatefulWidget {
  const AttendanceDayScreen({
    super.key,
    required this.date,
  });

  final DateTime date;

  @override
  ConsumerState<AttendanceDayScreen> createState() =>
      _AttendanceDayScreenState();

  static DateTime parseDate(String? value) {
    if (value == null || value.isEmpty) {
      return DateTime.now();
    }
    return DateTime.tryParse(value) ?? DateTime.now();
  }
}

class _AttendanceDayScreenState extends ConsumerState<AttendanceDayScreen> {
  final _notesController = TextEditingController();
  AttendanceType? _selectedType;
  int? _workDayId;
  bool _savingNotes = false;
  bool _savingShift = false;
  ProviderSubscription<AsyncValue<WorkDay?>>? _workDaySubscription;

  @override
  void initState() {
    super.initState();
    _workDaySubscription = ref.listenManual<AsyncValue<WorkDay?>>(
      attendanceWorkDayByDateProvider(widget.date),
      _handleWorkDayUpdate,
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    _workDaySubscription?.close();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final header = DateFormat.yMMMMEEEEd(locale).format(widget.date);

    final workDayState =
        ref.watch(attendanceWorkDayByDateProvider(widget.date));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.attendanceDayTitle)),
      body: workDayState.when(
        data: (workDay) {
          final theme = Theme.of(context);
          final shiftsState = workDay == null
              ? const AsyncValue<List<Shift>>.data([])
              : ref.watch(attendanceShiftsProvider(workDay.id));

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              Text(
                header,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.attendanceTypeLabel,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AttendanceType.values
                    .map(
                      (type) => ChoiceChip(
                        label: Text(_attendanceLabel(l10n, type)),
                        selected: _selectedType == type,
                        onSelected: (_) => _selectType(context, type),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _notesController,
                maxLines: 3,
                textDirection: Directionality.of(context),
                decoration: InputDecoration(
                  labelText: l10n.attendanceNotesLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _savingNotes ? null : () => _saveNotes(context),
                  child: _savingNotes
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.attendanceNotesSave),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.attendanceShiftsTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  TextButton.icon(
                    onPressed: _savingShift
                        ? null
                        : () => _addShift(context, workDay, shiftsState),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.attendanceAddShift),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              shiftsState.when(
                data: (shifts) => _ShiftList(
                  shifts: shifts,
                  date: widget.date,
                  onDelete: _deleteShift,
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, __) => Text(l10n.attendanceShiftLoadError),
              ),
              if (_workDayId != null) ...[
                const SizedBox(height: 20),
                AttachmentSection(
                  parentType: AttachmentParentType.workDay,
                  parentId: _workDayId!,
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => _deleteWorkDay(context),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete this day'),
                  style: OutlinedButton.styleFrom(foregroundColor: theme.colorScheme.error),
                ),
              ],
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(child: Text(l10n.attendanceLoadError)),
      ),
    );
  }

  Future<void> _selectType(BuildContext context, AttendanceType type) async {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(attendanceDayControllerProvider);
    if (controller == null) {
      return;
    }

    try {
      await controller.ensureDay(date: widget.date, attendanceType: type);
      if (!mounted) {
        return;
      }
      setState(() {
        _selectedType = type;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceSaveFailed)),
      );
    }
  }

  Future<void> _saveNotes(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(attendanceDayControllerProvider);
    if (controller == null) {
      return;
    }

    final workDayId = _workDayId;
    if (workDayId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceSelectTypeFirst)),
      );
      return;
    }

    setState(() => _savingNotes = true);

    try {
      await controller.updateDay(
        workDayId: workDayId,
        notes: _notesController.text.trim(),
      );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceNotesSaved)),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceNotesSaveFailed)),
      );
    } finally {
      if (mounted) {
        setState(() => _savingNotes = false);
      }
    }
  }

  Future<void> _addShift(
    BuildContext context,
    WorkDay? workDay,
    AsyncValue<List<Shift>> shiftsState,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (workDay == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceSelectTypeFirst)),
      );
      return;
    }

    final shifts = shiftsState.valueOrNull ?? const [];
    if (shifts.length >= AppConstants.maxShiftsPerDay) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceShiftLimitReached)),
      );
      return;
    }

    final start = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      helpText: l10n.attendanceShiftStart,
    );
    if (start == null) {
      return;
    }

    final end = await showTimePicker(
      context: context,
      initialTime: start,
      helpText: l10n.attendanceShiftEnd,
    );
    if (end == null) {
      return;
    }

    final breakMinutes = await _promptBreakMinutes(context);
    if (breakMinutes == null) {
      return;
    }

    final controller = ref.read(attendanceDayControllerProvider);
    if (controller == null) {
      return;
    }

    setState(() => _savingShift = true);

    final startTime = DateTime(
      widget.date.year,
      widget.date.month,
      widget.date.day,
      start.hour,
      start.minute,
    );
    final endTime = DateTime(
      widget.date.year,
      widget.date.month,
      widget.date.day,
      end.hour,
      end.minute,
    );

    try {
      await controller.addShift(
        workDayId: workDay.id,
        shift: ShiftInput(
          start: startTime,
          end: endTime,
          breakMinutes: breakMinutes,
        ),
      );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceShiftAdded)),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceShiftAddFailed)),
      );
    } finally {
      if (mounted) {
        setState(() => _savingShift = false);
      }
    }
  }

  Future<int?> _promptBreakMinutes(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: '0');
    var paidBreak = false;

    final result = await showDialog<int>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(l10n.attendanceShiftBreak),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    value: paidBreak,
                    onChanged: (value) {
                      setState(() {
                        paidBreak = value;
                      });
                    },
                    title: Text(l10n.attendanceBreakPaidLabel),
                    subtitle: Text(l10n.attendanceBreakPaidHint),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    enabled: !paidBreak,
                    decoration: InputDecoration(
                      labelText: l10n.attendanceShiftBreakMinutesLabel,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.cancelLabel),
                ),
                FilledButton(
                  onPressed: () {
                    final value = paidBreak
                        ? 0
                        : int.tryParse(controller.text.trim()) ?? 0;
                    Navigator.of(context).pop(value < 0 ? 0 : value);
                  },
                  child: Text(l10n.saveLabel),
                ),
              ],
            );
          },
        );
      },
    );

    controller.dispose();
    return result;
  }

  Future<void> _deleteShift(BuildContext context, Shift shift) async {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(attendanceDayControllerProvider);
    if (controller == null) {
      return;
    }

    try {
      await controller.deleteShift(shift.id);
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceShiftDeleteFailed)),
      );
    }
  }

  Future<void> _deleteWorkDay(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this day?'),
        content: const Text('This will remove all attendance data and shifts for this day.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.cancelLabel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.confirmLabel)),
        ],
      ),
    );
    if (confirmed != true) return;
    final controller = ref.read(attendanceDayControllerProvider);
    if (controller == null || _workDayId == null) return;
    try {
      await controller.deleteWorkDay(_workDayId!);
      if (!context.mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.attendanceShiftDeleteFailed)),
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

  void _handleWorkDayUpdate(
    AsyncValue<WorkDay?>? previous,
    AsyncValue<WorkDay?> next,
  ) {
    if (!mounted) {
      return;
    }

    final workDay = next.valueOrNull;
    final nextNotes = workDay?.notes ?? '';
    final shouldUpdate = workDay?.id != _workDayId ||
        workDay?.attendanceType != _selectedType ||
        nextNotes != _notesController.text;

    if (!shouldUpdate) {
      return;
    }

    setState(() {
      _workDayId = workDay?.id;
      _selectedType = workDay?.attendanceType;
      _notesController.text = nextNotes;
    });
  }
}

class _ShiftList extends StatelessWidget {
  const _ShiftList({
    required this.shifts,
    required this.date,
    required this.onDelete,
  });

  final List<Shift> shifts;
  final DateTime date;
  final Future<void> Function(BuildContext, Shift) onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final format = DateFormat.jm(locale);

    if (shifts.isEmpty) {
      return Text(l10n.attendanceNoShifts);
    }

    return Column(
      children: shifts
          .map(
            (shift) => Card(
              child: ListTile(
                title: Text(
                  '${format.format(shift.startTime.toLocal())} - ${format.format(shift.endTime.toLocal())}',
                ),
                subtitle: Text(
                  l10n.attendanceShiftBreakValue(shift.breakMinutes),
                ),
                trailing: IconButton(
                  tooltip: l10n.attendanceShiftDelete,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => onDelete(context, shift),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
