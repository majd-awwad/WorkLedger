import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/dashboard/presentation/dashboard_controller.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/gen/app_localizations.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final activeProfile = ref.watch(dashboardActiveProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dashboardTitle),
        actions: [
          IconButton(
            tooltip: l10n.profileListTitle,
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push(AppRoutes.profileList),
          ),
        ],
      ),
      body: activeProfile.when(
        data: (profile) {
          if (profile == null) {
            return _EmptyState(message: l10n.dashboardNoProfile);
          }
          final state = ref.watch(dashboardStateProvider);
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            child: state.when(
              data: (value) => _DashboardBody(state: value),
              loading: () => const _DashboardLoading(),
              error: (_, __) => _EmptyState(message: l10n.dashboardLoadError),
            ),
          );
        },
        loading: () => const _DashboardLoading(),
        error: (_, __) => _EmptyState(message: l10n.dashboardLoadError),
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({required this.state});

  final DashboardState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final monthLabel = DateFormat.yMMMM(locale).format(state.monthStart);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        _MonthHeader(label: monthLabel),
        const SizedBox(height: 16),
        _SnapshotCard(
          monthLabel: l10n.dashboardMonthLabel,
          totalHours: state.totalHours,
          overtimeHours: state.overtimeHours,
          summaries: state.monthlySummaries,
          locale: locale,
        ),
        if (state.debtAlerts.isNotEmpty) ...[
          const SizedBox(height: 16),
          _DebtAlert(entries: state.debtAlerts, locale: locale),
        ],
        if (state.missingEntries) ...[
          const SizedBox(height: 12),
          _MissingEntriesAlert(),
        ],
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.dashboardEarningsTrendTitle),
        const SizedBox(height: 12),
        _ChartCard(
          child: _EarningsTrendChart(
            months: state.trendMonths,
            series: state.earningsTrend,
            locale: locale,
          ),
        ),
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.dashboardAttendanceBreakdownTitle),
        const SizedBox(height: 12),
        _ChartCard(
          child: _AttendanceChart(
            breakdown: state.attendanceBreakdown,
            locale: locale,
          ),
        ),
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.dashboardExpenseBreakdownTitle),
        const SizedBox(height: 12),
        if (state.expenseByCurrency.isEmpty)
          _ChartCard(child: _NoDataMessage(message: l10n.dashboardNoData))
        else
          ...state.expenseByCurrency.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ChartCard(
                child: _ExpenseChart(
                  currency: entry.key,
                  slices: entry.value,
                  locale: locale,
                ),
              ),
            ),
          ),
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.dashboardRecentTransactionsTitle),
        const SizedBox(height: 12),
        _ChartCard(
          child: _RecentTransactions(
            transactions: state.recentTransactions,
            locale: locale,
          ),
        ),
      ],
    );
  }
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 10,
          height: 28,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SnapshotCard extends StatelessWidget {
  const _SnapshotCard({
    required this.monthLabel,
    required this.totalHours,
    required this.overtimeHours,
    required this.summaries,
    required this.locale,
  });

  final String monthLabel;
  final double totalHours;
  final double overtimeHours;
  final Map<String, BalanceSummary> summaries;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hoursFormat = NumberFormat('##0.0', locale);
    final totalText = hoursFormat.format(totalHours);
    final overtimeText = hoursFormat.format(overtimeHours);

    final chips = summaries.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary.withValues(alpha: 0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            monthLabel,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _SnapshotMetric(
                label: l10n.dashboardTotalHours,
                value: totalText,
              ),
              const SizedBox(width: 20),
              _SnapshotMetric(
                label: l10n.dashboardOvertimeHours,
                value: overtimeText,
              ),
            ],
          ),
          if (chips.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: chips
                  .map(
                    (entry) => _BalanceChip(
                      currency: entry.key,
                      summary: entry.value,
                      locale: locale,
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _SnapshotMetric extends StatelessWidget {
  const _SnapshotMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onPrimary.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _BalanceChip extends StatelessWidget {
  const _BalanceChip({
    required this.currency,
    required this.summary,
    required this.locale,
  });

  final String currency;
  final BalanceSummary summary;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final netText = CurrencyHelpers.formatMinorUnits(
      summary.netBalanceMinor,
      currencyCode: currency,
      locale: locale,
    );

    final textColor = summary.netBalanceMinor < 0
        ? theme.colorScheme.onErrorContainer
        : theme.colorScheme.onPrimary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.onPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        netText,
        style: theme.textTheme.bodySmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DebtAlert extends StatelessWidget {
  const _DebtAlert({
    required this.entries,
    required this.locale,
  });

  final List<MapEntry<String, BalanceSummary>> entries;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.error.withValues(alpha: 0.3),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.ledgerDebtAlertTitle,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onErrorContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.ledgerDebtAlertMessage,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onErrorContainer,
            ),
          ),
          const SizedBox(height: 12),
          ...entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    entry.key,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    CurrencyHelpers.formatMinorUnits(
                      entry.value.netBalanceMinor,
                      currencyCode: entry.key,
                      locale: locale,
                    ),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MissingEntriesAlert extends StatelessWidget {
  const _MissingEntriesAlert();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: theme.colorScheme.onTertiaryContainer,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dashboardMissingEntriesTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onTertiaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.dashboardMissingEntriesMessage,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onTertiaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: child,
    );
  }
}

class _EarningsTrendChart extends StatelessWidget {
  const _EarningsTrendChart({
    required this.months,
    required this.series,
    required this.locale,
  });

  final List<DateTime> months;
  final List<TrendSeries> series;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (months.isEmpty || series.isEmpty) {
      return _NoDataMessage(message: l10n.dashboardNoData);
    }

    final colors = _chartPalette;
    final maxY = _maxSeriesValue(series);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 220,
          child: LineChart(
            LineChartData(
              minY: 0,
              maxY: maxY == 0 ? 1 : maxY * 1.2,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: maxY == 0 ? 1 : maxY / 2,
                    reservedSize: 40,
                    getTitlesWidget: (value, _) => Text(
                      value.toStringAsFixed(0),
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    getTitlesWidget: (value, _) {
                      final index = value.toInt();
                      if (index < 0 || index >= months.length) {
                        return const SizedBox.shrink();
                      }
                      final label = DateFormat.MMM(locale).format(months[index]);
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          label,
                          style: const TextStyle(fontSize: 11),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineBarsData: List.generate(series.length, (index) {
                final color = colors[index % colors.length];
                final values = series[index].values;
                return LineChartBarData(
                  spots: List.generate(
                    values.length,
                    (spotIndex) => FlSpot(
                      spotIndex.toDouble(),
                      values[spotIndex],
                    ),
                  ),
                  isCurved: true,
                  color: color,
                  barWidth: 3,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: color.withValues(alpha: 0.12),
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          children: List.generate(series.length, (index) {
            final color = colors[index % colors.length];
            return _LegendItem(label: series[index].currency, color: color);
          }),
        ),
      ],
    );
  }
}

class _AttendanceChart extends StatelessWidget {
  const _AttendanceChart({
    required this.breakdown,
    required this.locale,
  });

  final List<AttendanceSlice> breakdown;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (breakdown.isEmpty) {
      return _NoDataMessage(message: l10n.dashboardNoData);
    }

    final total = breakdown.fold<int>(0, (sum, item) => sum + item.count);
    if (total == 0) {
      return _NoDataMessage(message: l10n.dashboardNoData);
    }

    final colors = _chartPalette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 210,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 48,
              sectionsSpace: 2,
              sections: List.generate(breakdown.length, (index) {
                final entry = breakdown[index];
                final percent = entry.count / total * 100;
                final color = colors[index % colors.length];
                return PieChartSectionData(
                  value: entry.count.toDouble(),
                  color: color,
                  radius: 52,
                  title: percent < 8
                      ? ''
                      : '${percent.toStringAsFixed(0)}%',
                  titleStyle: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: List.generate(breakdown.length, (index) {
            final entry = breakdown[index];
            final color = colors[index % colors.length];
            return _LegendItem(
              label: _attendanceTypeLabel(l10n, entry.type),
              color: color,
            );
          }),
        ),
      ],
    );
  }
}

class _ExpenseChart extends StatelessWidget {
  const _ExpenseChart({
    required this.currency,
    required this.slices,
    required this.locale,
  });

  final String currency;
  final List<ExpenseSlice> slices;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    if (slices.isEmpty) {
      return _NoDataMessage(message: l10n.dashboardNoData);
    }

    final ordered = [...slices]
      ..sort((a, b) => a.type.index.compareTo(b.type.index));
    final maxY = ordered
        .map((slice) => slice.amountMinor / 100.0)
        .fold<double>(0, (max, value) => value > max ? value : max);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          currency,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 220,
          child: BarChart(
            BarChartData(
              maxY: maxY == 0 ? 1 : maxY * 1.2,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(),
                rightTitles: const AxisTitles(),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 40,
                    getTitlesWidget: (value, _) => Text(
                      value.toStringAsFixed(0),
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, _) {
                      final index = value.toInt();
                      if (index < 0 || index >= ordered.length) {
                        return const SizedBox.shrink();
                      }
                      final label = _transactionTypeLabel(
                        l10n,
                        ordered[index].type,
                      );
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          label,
                          style: const TextStyle(fontSize: 10),
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups: List.generate(ordered.length, (index) {
                final value = ordered[index].amountMinor / 100.0;
                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: value,
                      width: 18,
                      borderRadius: BorderRadius.circular(6),
                      color: theme.colorScheme.primary,
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}

class _RecentTransactions extends StatelessWidget {
  const _RecentTransactions({
    required this.transactions,
    required this.locale,
  });

  final List<Transaction> transactions;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    if (transactions.isEmpty) {
      return _NoDataMessage(message: l10n.dashboardNoRecentTransactions);
    }

    return Column(
      children: transactions.map((transaction) {
        final signed = _signedAmount(transaction);
        final amountText = CurrencyHelpers.formatMinorUnits(
          signed,
          currencyCode: transaction.currency,
          locale: locale,
        );
        final dateText = DateFormat.MMMd(locale)
            .format(TimeHelpers.toLocal(transaction.date));
        final color = signed >= 0
            ? theme.colorScheme.primary
            : theme.colorScheme.error;

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _transactionTypeLabel(l10n, transaction.type),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      dateText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                amountText,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _NoDataMessage extends StatelessWidget {
  const _NoDataMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ),
    );
  }
}

class _DashboardLoading extends StatelessWidget {
  const _DashboardLoading();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surfaceContainerHighest;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SkeletonBox(height: 120, color: surface),
        const SizedBox(height: 16),
        _SkeletonBox(height: 140, color: surface),
        const SizedBox(height: 16),
        _SkeletonBox(height: 240, color: surface),
        const SizedBox(height: 16),
        _SkeletonBox(height: 220, color: surface),
        const SizedBox(height: 16),
        _SkeletonBox(height: 220, color: surface),
        const SizedBox(height: 16),
        _SkeletonBox(height: 160, color: surface),
      ],
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
      ),
    );
  }
}

double _maxSeriesValue(List<TrendSeries> series) {
  var maxValue = 0.0;
  for (final entry in series) {
    for (final value in entry.values) {
      if (value > maxValue) {
        maxValue = value;
      }
    }
  }
  return maxValue;
}

String _attendanceTypeLabel(AppLocalizations l10n, AttendanceType type) {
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

String _transactionTypeLabel(AppLocalizations l10n, TransactionType type) {
  switch (type) {
    case TransactionType.salary:
      return l10n.transactionTypeSalary;
    case TransactionType.advance:
      return l10n.transactionTypeAdvance;
    case TransactionType.bonus:
      return l10n.transactionTypeBonus;
    case TransactionType.transport:
      return l10n.transactionTypeTransport;
    case TransactionType.deduction:
      return l10n.transactionTypeDeduction;
    case TransactionType.custom:
      return l10n.transactionTypeCustom;
  }
}

int _signedAmount(Transaction transaction) {
  return _isEarning(transaction.type)
      ? transaction.amountMinor
      : -transaction.amountMinor;
}

bool _isEarning(TransactionType type) {
  switch (type) {
    case TransactionType.salary:
    case TransactionType.bonus:
      return true;
    case TransactionType.advance:
    case TransactionType.transport:
    case TransactionType.deduction:
    case TransactionType.custom:
      return false;
  }
}

const List<Color> _chartPalette = [
  Color(0xFF1A237E),
  Color(0xFF00897B),
  Color(0xFFE65100),
  Color(0xFF6A1B9A),
  Color(0xFF4E342E),
];
