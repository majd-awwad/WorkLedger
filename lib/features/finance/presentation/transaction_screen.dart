import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/features/finance/domain/transaction_service.dart';
import 'package:workledger/features/finance/presentation/transaction_providers.dart';
import 'package:workledger/gen/app_localizations.dart';
import 'package:workledger/shared/widgets/attachment_section.dart';

class TransactionScreen extends ConsumerStatefulWidget {
  const TransactionScreen({super.key, this.transactionId});

  final int? transactionId;

  @override
  ConsumerState<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends ConsumerState<TransactionScreen> {
  static const _currencies = ['SAR', 'USD', 'EUR', 'GBP', 'AED', 'EGP', 'ILS', 'KWD', 'QAR', 'BHD', 'OMR', 'JPY', 'CNY', 'TRY'];

  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _currencyController = TextEditingController();
  final _notesController = TextEditingController();

  TransactionType? _selectedType;
  DateTime _selectedDate = DateTime.now();
  bool _loading = true;
  bool _saving = false;
  bool _isEdit = false;

  @override
  void initState() {
    super.initState();
    _isEdit = widget.transactionId != null;
    if (_isEdit) {
      _loadTransaction();
    } else {
      _loading = false;
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _currencyController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadTransaction() async {
    final service = ref.read(transactionServiceProvider);
    if (service == null) return;
    final tx = await service.fetchById(widget.transactionId!);
    if (tx == null || !mounted) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    final major = (tx.amountMinor / 100).toStringAsFixed(2);
    _amountController.text = major;
    _currencyController.text = tx.currency;
    _notesController.text = tx.notes ?? '';
    setState(() {
      _selectedType = tx.type;
      _selectedDate = tx.date.toLocal();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? l10n.transactionEditTitle : l10n.transactionAddTitle),
        actions: [
          if (_isEdit)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _saving ? null : () => _delete(context),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                children: [
                  Text(l10n.transactionType, style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: TransactionType.values
                        .map((t) => ChoiceChip(
                              label: Text(_typeLabel(l10n, t)),
                              selected: _selectedType == t,
                              onSelected: (v) => setState(() => _selectedType = t),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l10n.transactionAmount,
                      border: const OutlineInputBorder(),
                      prefixText: _currencyController.text.isNotEmpty ? '${_currencyController.text} ' : null,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) return 'Required';
                      final v = double.tryParse(value.trim());
                      if (v == null || v <= 0) return 'Invalid amount';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _currencies.contains(_currencyController.text) ? _currencyController.text : null,
                    decoration: const InputDecoration(
                      labelText: 'Currency',
                      border: OutlineInputBorder(),
                    ),
                    items: _currencies.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      _currencyController.text = v;
                      setState(() {});
                    },
                    validator: (v) {
                      if (_currencyController.text.trim().isEmpty) return 'Required';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(12),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: l10n.transactionDate,
                        border: const OutlineInputBorder(),
                        suffixIcon: const Icon(Icons.calendar_today_outlined),
                      ),
                      child: Text(DateFormat.yMMMd().format(_selectedDate)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    textInputAction: TextInputAction.newline,
                    textDirection: Directionality.of(context),
                    decoration: InputDecoration(
                      labelText: l10n.transactionNotes,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  if (_isEdit) ...[
                    const SizedBox(height: 24),
                    AttachmentSection(
                      parentType: AttachmentParentType.transaction,
                      parentId: widget.transactionId!,
                      transactionService: ref.read(transactionServiceProvider),
                    ),
                  ],
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.check),
                    label: Text(_isEdit ? l10n.transactionUpdateSuccess : l10n.transactionAddTitle),
                  ),
                ],
              ),
            ),
    );
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => _selectedDate = date);
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a transaction type')),
      );
      return;
    }

    setState(() => _saving = true);
    final l10n = AppLocalizations.of(context);
    final service = ref.read(transactionServiceProvider);

    try {
      final amountText = _amountController.text.trim();
      final amountDouble = double.parse(amountText);
      final amountMinor = (amountDouble * 100).round();
      final currency = _currencyController.text.trim().toUpperCase();

      if (_isEdit) {
        await service!.updateTransaction(TransactionUpdateInput(
          id: widget.transactionId!,
          type: _selectedType,
          amountMinor: amountMinor,
          currency: currency,
          date: _selectedDate,
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        ));
      } else {
        await service!.createTransaction(TransactionCreateInput(
          type: _selectedType!,
          amountMinor: amountMinor,
          currency: currency,
          date: _selectedDate,
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        ));
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_isEdit ? l10n.transactionUpdateSuccess : l10n.transactionAddSuccess)),
      );
      context.pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.transactionAddFailed)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.transactionDeleteConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.cancelLabel)),
          FilledButton(onPressed: () => Navigator.of(ctx).pop(true), child: Text(l10n.deleteLabel)),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _saving = true);
    final service = ref.read(transactionServiceProvider);
    try {
      await service!.deleteTransaction(widget.transactionId!);
      if (!mounted) return;
      context.pop();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.transactionAddFailed)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _typeLabel(AppLocalizations l10n, TransactionType type) {
    switch (type) {
      case TransactionType.salary: return l10n.transactionTypeSalary;
      case TransactionType.advance: return l10n.transactionTypeAdvance;
      case TransactionType.bonus: return l10n.transactionTypeBonus;
      case TransactionType.transport: return l10n.transactionTypeTransport;
      case TransactionType.deduction: return l10n.transactionTypeDeduction;
      case TransactionType.custom: return l10n.transactionTypeCustom;
    }
  }
}
