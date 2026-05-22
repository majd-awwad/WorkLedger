import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/features/reports/domain/report_export_service.dart';
import 'package:workledger/features/reports/domain/report_models.dart';
import 'package:workledger/features/reports/presentation/reports_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  ReportType _selectedType = ReportType.attendance;
  ReportPeriod _selectedPeriod = ReportPeriod.monthly;
  DateTime _anchorDate = DateTime.now();
  DateTime? _customStart;
  DateTime? _customEnd;
  ReportResult? _result;
  bool _generating = false;
  bool _exportingPdf = false;
  bool _exportingExcel = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(l10n.reportsType, style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: ReportType.values.map((t) => ChoiceChip(
              label: Text(_typeLabel(t)),
              selected: _selectedType == t,
              onSelected: (_) => setState(() => _selectedType = t),
            )).toList(),
          ),
          const SizedBox(height: 20),
          Text(l10n.reportsPeriod, style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: ReportPeriod.values.map((p) => ChoiceChip(
              label: Text(_periodLabel(p)),
              selected: _selectedPeriod == p,
              onSelected: (_) => setState(() => _selectedPeriod = p),
            )).toList(),
          ),
          const SizedBox(height: 16),
          _buildDateSelector(),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _generating ? null : _generate,
            icon: _generating
                ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.play_arrow),
            label: Text(l10n.reportsGenerate),
          ),
          if (_result != null) ...[
            const SizedBox(height: 24),
            _buildResult(theme, l10n),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _exportingPdf ? null : () => _export(ReportExportFormat.pdf),
                    icon: _exportingPdf
                        ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.picture_as_pdf_outlined),
                    label: Text(l10n.reportsExportPdf),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _exportingExcel ? null : () => _export(ReportExportFormat.excel),
                    icon: _exportingExcel
                        ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.table_chart_outlined),
                    label: Text(l10n.reportsExportExcel),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDateSelector() {
    switch (_selectedPeriod) {
      case ReportPeriod.daily:
        return _dateTile(_anchorDate, (d) => setState(() => _anchorDate = d));
      case ReportPeriod.weekly:
        return _dateTile(_anchorDate, (d) => setState(() => _anchorDate = d));
      case ReportPeriod.monthly:
        return _monthYearPicker();
      case ReportPeriod.yearly:
        return _yearPicker();
      case ReportPeriod.custom:
        return Row(
          children: [
            Expanded(child: _dateTile(_customStart ?? DateTime.now(), (d) => setState(() => _customStart = d))),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('to')),
            Expanded(child: _dateTile(_customEnd ?? DateTime.now(), (d) => setState(() => _customEnd = d))),
          ],
        );
    }
  }

  Widget _monthYearPicker() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _prevMonth,
            icon: const Icon(Icons.chevron_left),
            label: const SizedBox.shrink(),
          ),
        ),
        const SizedBox(width: 12),
        Text(DateFormat.yMMMM().format(_anchorDate)),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _nextMonth,
            icon: const Icon(Icons.chevron_right),
            label: const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget _yearPicker() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => setState(() => _anchorDate = DateTime(_anchorDate.year - 1)),
            icon: const Icon(Icons.chevron_left),
            label: const SizedBox.shrink(),
          ),
        ),
        const SizedBox(width: 12),
        Text(_anchorDate.year.toString()),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => setState(() => _anchorDate = DateTime(_anchorDate.year + 1)),
            icon: const Icon(Icons.chevron_right),
            label: const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget _dateTile(DateTime date, ValueChanged<DateTime> onChanged) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) onChanged(picked);
      },
      child: InputDecorator(
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          suffixIcon: Icon(Icons.calendar_today_outlined),
        ),
        child: Text(DateFormat.yMMMd().format(_anchorDate)),
      ),
    );
  }

  void _prevMonth() {
    setState(() => _anchorDate = DateTime(_anchorDate.year, _anchorDate.month - 1));
  }

  void _nextMonth() {
    setState(() => _anchorDate = DateTime(_anchorDate.year, _anchorDate.month + 1));
  }

  Future<void> _generate() async {
    setState(() => _generating = true);
    final service = ref.read(reportServiceProvider);
    if (service == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No active profile')),
        );
      }
      setState(() => _generating = false);
      return;
    }

    final range = rangeFromPeriod(
      period: _selectedPeriod,
      anchor: _anchorDate,
      customStart: _selectedPeriod == ReportPeriod.custom ? _customStart : null,
      customEnd: _selectedPeriod == ReportPeriod.custom ? _customEnd : null,
    );
    final request = ReportRequest(type: _selectedType, range: range);

    try {
      final result = await service.generateReport(request);
      if (mounted) {
        setState(() => _result = result);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Report failed: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _generating = false);
      }
    }
  }

  Widget _buildResult(ThemeData theme, AppLocalizations l10n) {
    if (_result == null) return const SizedBox.shrink();

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _resultContent(theme),
        ),
      ),
    );
  }

  List<Widget> _resultContent(ThemeData theme) {
    final report = _result!;
    final rangeText = '${DateFormat.yMd().format(report.range.start)} - ${DateFormat.yMd().format(report.range.end)}';
    final widgets = <Widget>[
      Text(_typeLabel(report.type), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
      const SizedBox(height: 4),
      Text(rangeText, style: theme.textTheme.bodySmall),
      const SizedBox(height: 16),
    ];

    if (report is AttendanceReport) {
      widgets.addAll([
        _statRow('Work days', '${report.totalWorkDays}'),
        _statRow('Total shifts', '${report.totalShifts}'),
        _statRow('Total hours', report.totalHours.toStringAsFixed(2)),
        _statRow('Overtime hours', report.overtimeHours.toStringAsFixed(2)),
        const SizedBox(height: 8),
        Text('By type', style: theme.textTheme.titleSmall),
        ...report.attendanceCounts.entries.map((e) =>
          _statRow(e.key.name, '${e.value}')),
      ]);
      if (report.totalWorkDays == 0) {
        widgets.add(Text('No data for selected period'));
      }
    } else if (report is FinancialReport) {
      widgets.add(_statRow('Transactions', '${report.transactionCount}'));
      for (final entry in report.summaries.entries) {
        final s = entry.value;
        widgets.add(const SizedBox(height: 8));
        widgets.add(Text(entry.key, style: theme.textTheme.titleSmall));
        widgets.add(_statRow('Earnings', CurrencyHelpers.formatMinorUnits(s.earningsMinor, currencyCode: entry.key)));
        widgets.add(_statRow('Deductions', CurrencyHelpers.formatMinorUnits(s.deductionsMinor, currencyCode: entry.key)));
        widgets.add(_statRow('Net', CurrencyHelpers.formatMinorUnits(s.netBalanceMinor, currencyCode: entry.key)));
      }
      if (report.transactionCount == 0) {
        widgets.add(Text('No data for selected period'));
      }
    } else if (report is ComprehensiveReport) {
      final a = report.attendance;
      final f = report.financial;
      widgets.add(Text('Attendance', style: theme.textTheme.titleSmall));
      widgets.add(_statRow('Work days', '${a.totalWorkDays}'));
      widgets.add(_statRow('Total hours', a.totalHours.toStringAsFixed(2)));
      if (a.totalWorkDays == 0) widgets.add(Text('No attendance data'));
      widgets.add(const SizedBox(height: 12));
      widgets.add(Text('Financial', style: theme.textTheme.titleSmall));
      widgets.add(_statRow('Transactions', '${f.transactionCount}'));
      for (final entry in f.summaries.entries) {
        widgets.add(_statRow('Net ${entry.key}', CurrencyHelpers.formatMinorUnits(entry.value.netBalanceMinor, currencyCode: entry.key)));
      }
      if (f.transactionCount == 0) widgets.add(Text('No financial data'));
    }

    return widgets;
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Future<void> _export(ReportExportFormat format) async {
    final report = _result;
    if (report == null) return;

    if (format == ReportExportFormat.pdf) {
      setState(() => _exportingPdf = true);
    } else {
      setState(() => _exportingExcel = true);
    }

    try {
      final service = ref.read(reportExportServiceProvider);
      final payload = await service.export(report, format: format);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/${payload.fileName}');
      await file.writeAsBytes(payload.bytes);
      await Share.shareXFiles([XFile(file.path)], text: 'WorkLedger Report');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _exportingPdf = false;
          _exportingExcel = false;
        });
      }
    }
  }

  String _typeLabel(ReportType type) {
    switch (type) {
      case ReportType.attendance: return 'Attendance';
      case ReportType.financial: return 'Financial';
      case ReportType.comprehensive: return 'Comprehensive';
    }
  }

  String _periodLabel(ReportPeriod period) {
    switch (period) {
      case ReportPeriod.daily: return 'Daily';
      case ReportPeriod.weekly: return 'Weekly';
      case ReportPeriod.monthly: return 'Monthly';
      case ReportPeriod.yearly: return 'Yearly';
      case ReportPeriod.custom: return 'Custom';
    }
  }
}
