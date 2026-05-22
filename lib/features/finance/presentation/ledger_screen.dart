import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/core/utils/time_helpers.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';
import 'package:workledger/features/finance/presentation/ledger_controller.dart';
import 'package:workledger/gen/app_localizations.dart';

class LedgerScreen extends ConsumerWidget {
  const LedgerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final activeProfile = ref.watch(activeProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.ledgerTitle),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.transactionAdd),
        child: const Icon(Icons.add),
      ),
      body: activeProfile.when(
        data: (profile) {
          if (profile == null) {
            return _EmptyState(message: l10n.ledgerNoProfile);
          }
          final ledgerState = ref.watch(ledgerStateProvider);
          return ledgerState.when(
            data: (state) => _LedgerBody(state: state),
            loading: () => const _LedgerLoading(),
            error: (_, __) => _EmptyState(message: l10n.ledgerLoadError),
          );
        },
        loading: () => const _LedgerLoading(),
        error: (_, __) => _EmptyState(message: l10n.ledgerLoadError),
      ),
    );
  }
}

class _LedgerBody extends StatelessWidget {
  const _LedgerBody({required this.state});

  final LedgerState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final debtEntries = state.summaries.entries
        .where((entry) => entry.value.netBalanceMinor < 0)
        .toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    if (state.entries.isEmpty) {
      return _EmptyState(message: l10n.ledgerEmpty);
    }

    final headerItems = <Widget>[];
    if (debtEntries.isNotEmpty) {
      headerItems.add(_DebtAlert(entries: debtEntries, locale: locale));
      headerItems.add(const SizedBox(height: 12));
    }
    if (state.summaries.isNotEmpty) {
      headerItems.add(_LedgerSummary(summaries: state.summaries));
      headerItems.add(const SizedBox(height: 16));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: headerItems.length + state.entries.length,
      itemBuilder: (context, index) {
        if (index < headerItems.length) {
          return headerItems[index];
        }
        return _LedgerEntryTile(entry: state.entries[index - headerItems.length]);
      },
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
    final surface = theme.colorScheme.errorContainer;
    final onSurface = theme.colorScheme.onErrorContainer;

    return Container(
      decoration: BoxDecoration(
        color: surface,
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
              color: onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.ledgerDebtAlertMessage,
            style: theme.textTheme.bodySmall?.copyWith(color: onSurface),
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
                      color: onSurface,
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
                      color: onSurface,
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

class _LedgerSummary extends StatelessWidget {
  const _LedgerSummary({required this.summaries});

  final Map<String, BalanceSummary> summaries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final entries = summaries.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.ledgerSummaryTitle,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        ...entries.map(
          (entry) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _SummaryCard(
              currency: entry.key,
              summary: entry.value,
              locale: locale,
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.currency,
    required this.summary,
    required this.locale,
  });

  final String currency;
  final BalanceSummary summary;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final earningsText = CurrencyHelpers.formatMinorUnits(
      summary.earningsMinor,
      currencyCode: currency,
      locale: locale,
    );
    final deductionsText = CurrencyHelpers.formatMinorUnits(
      summary.deductionsMinor,
      currencyCode: currency,
      locale: locale,
    );
    final netText = CurrencyHelpers.formatMinorUnits(
      summary.netBalanceMinor,
      currencyCode: currency,
      locale: locale,
    );

    final surface = theme.colorScheme.surfaceContainerHighest;
    final accent = theme.colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
        gradient: LinearGradient(
          colors: [
            surface,
            accent.withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            currency,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _SummaryRow(label: l10n.ledgerEarnings, value: earningsText),
          const SizedBox(height: 6),
          _SummaryRow(label: l10n.ledgerDeductions, value: deductionsText),
          const SizedBox(height: 6),
          _SummaryRow(
            label: l10n.ledgerNetBalance,
            value: netText,
            valueStyle: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueStyle,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text(value, style: valueStyle ?? theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _LedgerEntryTile extends StatelessWidget {
  const _LedgerEntryTile({required this.entry});

  final LedgerEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final theme = Theme.of(context);

    final transaction = entry.transaction;
    final signedAmount = CurrencyHelpers.formatMinorUnits(
      entry.signedAmountMinor,
      currencyCode: transaction.currency,
      locale: locale,
    );
    final runningAmount = CurrencyHelpers.formatMinorUnits(
      entry.runningBalanceMinor,
      currencyCode: transaction.currency,
      locale: locale,
    );

    final dateText = DateFormat.yMMMd(locale)
        .format(TimeHelpers.toLocal(transaction.date));

    final amountColor = entry.signedAmountMinor >= 0
        ? theme.colorScheme.primary
        : theme.colorScheme.error;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/transactions/edit/${transaction.id}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _transactionTypeLabel(l10n, transaction.type),
                    style: theme.textTheme.titleSmall,
                  ),
                  Text(
                    signedAmount,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: amountColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(dateText, style: theme.textTheme.bodySmall),
              if (transaction.notes != null && transaction.notes!.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    transaction.notes!,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 8),
              Text(
                '${l10n.ledgerRunningBalance}: $runningAmount',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LedgerLoading extends StatelessWidget {
  const _LedgerLoading();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surfaceContainerHighest;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SkeletonBox(height: 160, color: surface),
        const SizedBox(height: 16),
        ...List.generate(
          6,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _SkeletonBox(height: 72, color: surface),
          ),
        ),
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
        borderRadius: BorderRadius.circular(16),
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
