import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/core/database/profile_database.dart';
import 'package:workledger/core/utils/currency_helpers.dart';
import 'package:workledger/features/archive/domain/archive_service.dart';
import 'package:workledger/gen/app_localizations.dart';
import 'package:workledger/shared/widgets/confirm_dialog.dart';
import 'package:workledger/shared/widgets/empty_state.dart';

class ArchiveScreen extends ConsumerStatefulWidget {
  const ArchiveScreen({super.key});

  @override
  ConsumerState<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchiveScreenState extends ConsumerState<ArchiveScreen> {
  List<WorkDay> _workDays = [];
  List<Transaction> _transactions = [];
  bool _loading = true;
  bool _initialLoadDone = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialLoadDone) {
      _initialLoadDone = true;
      _load();
    }
  }

  Future<void> _load() async {
    final service = ref.read(archiveServiceProvider);
    if (service == null) return;

    setState(() => _loading = true);
    try {
      final wd = await service.getArchivedWorkDays();
      final tx = await service.getArchivedTransactions();
      if (mounted) {
        setState(() {
          _workDays = wd;
          _transactions = tx;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  Future<void> _restoreWorkDay(int id) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Restore Work Day',
      message: 'Restore this archived work day?',
    );
    if (confirmed != true) return;

    final service = ref.read(archiveServiceProvider);
    if (service == null) return;
    await service.restoreWorkDay(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Work day restored')),
      );
      _load();
    }
  }

  Future<void> _restoreTransaction(int id) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Restore Transaction',
      message: 'Restore this archived transaction?',
    );
    if (confirmed != true) return;

    final service = ref.read(archiveServiceProvider);
    if (service == null) return;
    await service.restoreTransaction(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction restored')),
      );
      _load();
    }
  }

  Future<void> _deleteWorkDay(int id) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Permanently Delete',
      message: 'This cannot be undone. Delete this work day permanently?',
      isDestructive: true,
    );
    if (confirmed != true) return;

    final service = ref.read(archiveServiceProvider);
    if (service == null) return;
    await service.permanentlyDeleteWorkDay(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Work day permanently deleted')),
      );
      _load();
    }
  }

  Future<void> _deleteTransaction(int id) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Permanently Delete',
      message: 'This cannot be undone. Delete this transaction permanently?',
      isDestructive: true,
    );
    if (confirmed != true) return;

    final service = ref.read(archiveServiceProvider);
    if (service == null) return;
    await service.permanentlyDeleteTransaction(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction permanently deleted')),
      );
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.archiveTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _workDays.isEmpty && _transactions.isEmpty
              ? EmptyState(
                  icon: Icons.archive_outlined,
                  message: 'No archived items',
                )
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                    children: [
                      if (_workDays.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('Work Days (${_workDays.length})',
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        ..._workDays.map((wd) => _workDayTile(wd)),
                        const SizedBox(height: 16),
                      ],
                      if (_transactions.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('Transactions (${_transactions.length})',
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                        ),
                        ..._transactions.map((tx) => _transactionTile(tx)),
                      ],
                    ],
                  ),
                ),
    );
  }

  Widget _workDayTile(WorkDay wd) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.calendar_month_outlined),
        title: Text(DateFormat.yMd().format(wd.date)),
        subtitle: Text(wd.status == RecordStatus.archived ? 'Archived' : 'Active'),
        trailing: PopupMenuButton<String>(
          onSelected: (v) {
            if (v == 'restore') _restoreWorkDay(wd.id);
            if (v == 'delete') _deleteWorkDay(wd.id);
          },
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'restore', child: Text('Restore')),
            const PopupMenuItem(value: 'delete', child: Text('Delete permanently')),
          ],
        ),
      ),
    );
  }

  Widget _transactionTile(Transaction tx) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.receipt_outlined),
        title: Text('${tx.type.name} - ${CurrencyHelpers.formatMinorUnits(tx.amountMinor, currencyCode: tx.currency)}'),
        subtitle: Text(DateFormat.yMd().format(tx.date)),
        trailing: PopupMenuButton<String>(
          onSelected: (v) {
            if (v == 'restore') _restoreTransaction(tx.id);
            if (v == 'delete') _deleteTransaction(tx.id);
          },
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'restore', child: Text('Restore')),
            const PopupMenuItem(value: 'delete', child: Text('Delete permanently')),
          ],
        ),
      ),
    );
  }
}
