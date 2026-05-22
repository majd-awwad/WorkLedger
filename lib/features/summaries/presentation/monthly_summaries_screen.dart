import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/features/finance/presentation/monthly_summary_providers.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/shared/widgets/empty_state.dart';

final _allYearMonthsProvider = FutureProvider<List<MonthlySummary>>((ref) async {
  final db = ref.watch(activeProfileDatabaseProvider);
  if (db == null) return [];
  final dao = db.monthlySummariesDao;
  final results = <MonthlySummary>[];
  final now = DateTime.now();
  for (int year = now.year - 1; year <= now.year; year++) {
    for (int month = 1; month <= 12; month++) {
      final ym = '${year}-${month.toString().padLeft(2, '0')}';
      final summary = await dao.fetchByYearMonth(ym);
      if (summary != null) results.add(summary);
    }
  }
  results.sort((a, b) => b.yearMonth.compareTo(a.yearMonth));
  return results;
});

class MonthlySummariesScreen extends ConsumerStatefulWidget {
  const MonthlySummariesScreen({super.key});

  @override
  ConsumerState<MonthlySummariesScreen> createState() => _MonthlySummariesScreenState();
}

class _MonthlySummariesScreenState extends ConsumerState<MonthlySummariesScreen> {
  bool _generating = false;

  Future<void> _generateForMonth(int year, int month) async {
    setState(() => _generating = true);
    try {
      final service = ref.read(monthlySummaryServiceProvider);
      if (service == null) return;
      await service.generateAndSave(year, month);
      ref.invalidate(_allYearMonthsProvider);
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final summariesAsync = ref.watch(_allYearMonthsProvider);
    final service = ref.watch(monthlySummaryServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Summaries')),
      body: summariesAsync.when(
        data: (summaries) {
          if (summaries.isEmpty) {
            return const EmptyState(icon: Icons.summarize_outlined, message: 'No summaries yet');
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            itemCount: summaries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final s = summaries[index];
              return Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.yearMonth, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      _row('Earnings', CurrencyHelpers.formatMinorUnits(s.totalEarningsMinor, currencyCode: s.currency)),
                      _row('Deductions', CurrencyHelpers.formatMinorUnits(s.totalDeductionsMinor, currencyCode: s.currency)),
                      _row('Net', CurrencyHelpers.formatMinorUnits(s.netBalanceMinor, currencyCode: s.currency)),
                      const Divider(),
                      _row('Hours', s.totalHours.toStringAsFixed(1)),
                      if (s.overtimeHours > 0) _row('Overtime', s.overtimeHours.toStringAsFixed(1)),
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_generating)
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
          FloatingActionButton.extended(
            heroTag: 'generate',
            onPressed: service == null || _generating
                ? null
                : () => _generateForMonth(DateTime.now().year, DateTime.now().month),
            icon: const Icon(Icons.auto_graph_outlined),
            label: const Text('Generate This Month'),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}
