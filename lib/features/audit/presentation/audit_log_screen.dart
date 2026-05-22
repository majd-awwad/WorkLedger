import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:workledger/features/audit/presentation/audit_providers.dart';
import 'package:workledger/shared/widgets/empty_state.dart';

class AuditLogScreen extends ConsumerWidget {
  const AuditLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(auditLogsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Audit Log')),
      body: logsAsync.when(
        data: (logs) {
          if (logs.isEmpty) {
            return const EmptyState(icon: Icons.history_outlined, message: 'No audit logs');
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            itemCount: logs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final log = logs[index];
              return ListTile(
                dense: true,
                leading: Icon(_actionIcon(log.action.name), size: 20),
                title: Text('${log.tableNameValue} #${log.recordId}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                subtitle: Text('${log.action.name} - ${DateFormat.yMd().add_jm().format(log.performedAt)}', style: const TextStyle(fontSize: 11)),
                trailing: PopupMenuButton<String>(
                  itemBuilder: (_) => [
                    if (log.oldValues != null) const PopupMenuItem(value: 'old', child: Text('Old values')),
                    if (log.newValues != null) const PopupMenuItem(value: 'new', child: Text('New values')),
                  ],
                  onSelected: (v) {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(v == 'old' ? 'Old Values' : 'New Values'),
                        content: SingleChildScrollView(
                          child: Text(v == 'old' ? log.oldValues! : log.newValues!),
                        ),
                        actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close'))],
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  IconData _actionIcon(String action) {
    switch (action) {
      case 'create': return Icons.add_circle_outline;
      case 'update': return Icons.edit_outlined;
      case 'delete': return Icons.delete_outline;
      case 'archive': return Icons.archive_outlined;
      case 'restore': return Icons.restore_outlined;
      default: return Icons.info_outline;
    }
  }
}
