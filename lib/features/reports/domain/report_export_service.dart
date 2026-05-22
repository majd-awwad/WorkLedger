import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/reports/domain/report_models.dart';

enum ReportExportFormat {
  pdf,
  excel,
}

class ReportExportPayload {
  const ReportExportPayload({
    required this.bytes,
    required this.fileName,
    required this.mimeType,
  });

  final Uint8List bytes;
  final String fileName;
  final String mimeType;
}

class ReportExportService {
  ReportExportService({String? locale}) : _locale = locale ?? 'en';

  final String _locale;

  Future<ReportExportPayload> export(
    ReportResult report, {
    ReportExportFormat format = ReportExportFormat.pdf,
  }) async {
    switch (format) {
      case ReportExportFormat.pdf:
        return _exportPdf(report);
      case ReportExportFormat.excel:
        return _exportExcel(report);
    }
  }

  Future<ReportExportPayload> _exportPdf(ReportResult report) async {
    final document = pw.Document();
    final rangeText = _rangeLabel(report.range);

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return [
            pw.Text(
              _reportTitle(report.type),
              style: pw.TextStyle(
                fontSize: 20,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Text('Range: $rangeText'),
            pw.SizedBox(height: 16),
            ..._buildReportSections(report),
          ];
        },
      ),
    );

    final bytes = await document.save();
    return ReportExportPayload(
      bytes: bytes,
      fileName: '${_fileBaseName(report)}.pdf',
      mimeType: 'application/pdf',
    );
  }

  Future<ReportExportPayload> _exportExcel(ReportResult report) async {
    final excel = Excel.createExcel();
    final sheet = excel[excel.getDefaultSheet() ?? 'Sheet1'];

    _appendRow(sheet, [_reportTitle(report.type)]);
    _appendRow(sheet, ['Range', _rangeLabel(report.range)]);
    _appendRow(sheet, []);

    _buildExcelSections(sheet, report);

    final bytes = excel.encode();
    if (bytes == null) {
      throw StateError('Failed to encode Excel report');
    }

    return ReportExportPayload(
      bytes: Uint8List.fromList(bytes),
      fileName: '${_fileBaseName(report)}.xlsx',
      mimeType:
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    );
  }

  List<pw.Widget> _buildReportSections(ReportResult report) {
    if (report is AttendanceReport) {
      return _attendanceSection(report);
    }
    if (report is FinancialReport) {
      return _financialSection(report);
    }
    if (report is ComprehensiveReport) {
      return [
        ..._attendanceSection(report.attendance),
        pw.SizedBox(height: 16),
        ..._financialSection(report.financial),
      ];
    }
    return [];
  }

  void _buildExcelSections(Sheet sheet, ReportResult report) {
    if (report is AttendanceReport) {
      _writeAttendanceSheet(sheet, report);
      return;
    }
    if (report is FinancialReport) {
      _writeFinancialSheet(sheet, report);
      return;
    }
    if (report is ComprehensiveReport) {
      _writeAttendanceSheet(sheet, report.attendance);
      _appendRow(sheet, []);
      _writeFinancialSheet(sheet, report.financial);
    }
  }

  List<pw.Widget> _attendanceSection(AttendanceReport report) {
    final counts = report.attendanceCounts.entries.toList()
      ..sort((a, b) => a.key.index.compareTo(b.key.index));

    return [
      _sectionTitle('Attendance summary'),
      _kvRow('Total work days', report.totalWorkDays.toString()),
      _kvRow('Total shifts', report.totalShifts.toString()),
      _kvRow('Total hours', report.totalHours.toStringAsFixed(2)),
      _kvRow('Overtime hours', report.overtimeHours.toStringAsFixed(2)),
      pw.SizedBox(height: 8),
      _sectionTitle('Attendance counts'),
      if (counts.isEmpty)
        pw.Text('No attendance entries')
      else
        ...counts.map(
          (entry) => _kvRow(
            _attendanceLabel(entry.key),
            entry.value.toString(),
          ),
        ),
    ];
  }

  List<pw.Widget> _financialSection(FinancialReport report) {
    final summaryEntries = report.summaries.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return [
      _sectionTitle('Financial summary'),
      _kvRow('Transaction count', report.transactionCount.toString()),
      pw.SizedBox(height: 8),
      _sectionTitle('By currency'),
      if (summaryEntries.isEmpty)
        pw.Text('No transactions in range')
      else
        ...summaryEntries.map(
          (entry) => _currencySummary(entry.key, entry.value),
        ),
      pw.SizedBox(height: 8),
      _sectionTitle('Totals by type'),
      ..._financialTypeTables(report),
    ];
  }

  pw.Widget _currencySummary(String currency, BalanceSummary summary) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(currency),
          _kvRow(
            'Earnings',
            CurrencyHelpers.formatMinorUnits(
              summary.earningsMinor,
              currencyCode: currency,
              locale: _locale,
            ),
          ),
          _kvRow(
            'Deductions',
            CurrencyHelpers.formatMinorUnits(
              summary.deductionsMinor,
              currencyCode: currency,
              locale: _locale,
            ),
          ),
          _kvRow(
            'Net balance',
            CurrencyHelpers.formatMinorUnits(
              summary.netBalanceMinor,
              currencyCode: currency,
              locale: _locale,
            ),
          ),
        ],
      ),
    );
  }

  List<pw.Widget> _financialTypeTables(FinancialReport report) {
    final currencies = report.totalsByType.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    if (currencies.isEmpty) {
      return [pw.Text('No transaction totals')];
    }

    return currencies.map((entry) {
      final rows = entry.value.entries.toList()
        ..sort((a, b) => a.key.index.compareTo(b.key.index));
      return pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 8),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(entry.key),
            ...rows.map(
              (row) => _kvRow(
                _transactionLabel(row.key),
                CurrencyHelpers.formatMinorUnits(
                  row.value,
                  currencyCode: entry.key,
                  locale: _locale,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  void _writeAttendanceSheet(Sheet sheet, AttendanceReport report) {
    _appendRow(sheet, ['Attendance summary']);
    _appendRow(sheet, ['Total work days', report.totalWorkDays]);
    _appendRow(sheet, ['Total shifts', report.totalShifts]);
    _appendRow(sheet, ['Total hours', report.totalHours]);
    _appendRow(sheet, ['Overtime hours', report.overtimeHours]);
    _appendRow(sheet, []);
    _appendRow(sheet, ['Attendance counts']);

    final entries = report.attendanceCounts.entries.toList()
      ..sort((a, b) => a.key.index.compareTo(b.key.index));
    if (entries.isEmpty) {
      _appendRow(sheet, ['No attendance entries']);
      return;
    }

    for (final entry in entries) {
      _appendRow(sheet, [_attendanceLabel(entry.key), entry.value]);
    }
  }

  void _writeFinancialSheet(Sheet sheet, FinancialReport report) {
    _appendRow(sheet, ['Financial summary']);
    _appendRow(sheet, ['Transaction count', report.transactionCount]);
    _appendRow(sheet, []);
    _appendRow(sheet, ['By currency']);

    final summaries = report.summaries.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    if (summaries.isEmpty) {
      _appendRow(sheet, ['No transactions in range']);
    } else {
      for (final entry in summaries) {
        _appendRow(sheet, [entry.key]);
        _appendRow(sheet, [
          'Earnings',
          CurrencyHelpers.formatMinorUnits(
            entry.value.earningsMinor,
            currencyCode: entry.key,
            locale: _locale,
          ),
        ]);
        _appendRow(sheet, [
          'Deductions',
          CurrencyHelpers.formatMinorUnits(
            entry.value.deductionsMinor,
            currencyCode: entry.key,
            locale: _locale,
          ),
        ]);
        _appendRow(sheet, [
          'Net balance',
          CurrencyHelpers.formatMinorUnits(
            entry.value.netBalanceMinor,
            currencyCode: entry.key,
            locale: _locale,
          ),
        ]);
      }
    }

    _appendRow(sheet, []);
    _appendRow(sheet, ['Totals by type']);

    final totals = report.totalsByType.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    if (totals.isEmpty) {
      _appendRow(sheet, ['No transaction totals']);
      return;
    }

    for (final entry in totals) {
      _appendRow(sheet, [entry.key]);
      final rows = entry.value.entries.toList()
        ..sort((a, b) => a.key.index.compareTo(b.key.index));
      for (final row in rows) {
        _appendRow(sheet, [
          _transactionLabel(row.key),
          CurrencyHelpers.formatMinorUnits(
            row.value,
            currencyCode: entry.key,
            locale: _locale,
          ),
        ]);
      }
    }
  }

  pw.Widget _sectionTitle(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  pw.Widget _kvRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label),
          pw.Text(value),
        ],
      ),
    );
  }

  String _fileBaseName(ReportResult report) {
    final formatter = DateFormat('yyyyMMdd');
    final start = formatter.format(report.range.start);
    final end = formatter.format(report.range.end);
    return 'report_${report.type.name}_$start-$end';
  }

  String _reportTitle(ReportType type) {
    switch (type) {
      case ReportType.attendance:
        return 'Attendance Report';
      case ReportType.financial:
        return 'Financial Report';
      case ReportType.comprehensive:
        return 'Comprehensive Report';
    }
  }

  String _rangeLabel(ReportRange range) {
    final formatter = DateFormat('yyyy-MM-dd', _locale);
    final start = formatter.format(TimeHelpers.toLocal(range.start));
    final end = formatter.format(TimeHelpers.toLocal(range.end));
    return '$start - $end';
  }

  String _attendanceLabel(AttendanceType type) {
    switch (type) {
      case AttendanceType.fullTime:
        return 'Full time';
      case AttendanceType.halfDay:
        return 'Half day';
      case AttendanceType.freelance:
        return 'Freelance';
      case AttendanceType.field:
        return 'Field';
      case AttendanceType.vacation:
        return 'Vacation';
      case AttendanceType.sick:
        return 'Sick';
      case AttendanceType.absent:
        return 'Absent';
    }
  }

  String _transactionLabel(TransactionType type) {
    switch (type) {
      case TransactionType.salary:
        return 'Salary';
      case TransactionType.advance:
        return 'Advance';
      case TransactionType.bonus:
        return 'Bonus';
      case TransactionType.transport:
        return 'Transport';
      case TransactionType.deduction:
        return 'Deduction';
      case TransactionType.custom:
        return 'Custom';
    }
  }

  void _appendRow(Sheet sheet, List<Object?> values) {
    final row = values.map(_toCellValue).toList();
    sheet.appendRow(row);
  }

  CellValue? _toCellValue(Object? value) {
    if (value == null) {
      return null;
    }
    if (value is CellValue) {
      return value;
    }
    if (value is int) {
      return IntCellValue(value);
    }
    if (value is double) {
      return DoubleCellValue(value);
    }
    if (value is num) {
      return DoubleCellValue(value.toDouble());
    }
    if (value is bool) {
      return BoolCellValue(value);
    }
    if (value is DateTime) {
      return DateTimeCellValue.fromDateTime(value);
    }
    return TextCellValue(value.toString());
  }
}
