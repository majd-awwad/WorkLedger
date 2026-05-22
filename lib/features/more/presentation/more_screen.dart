import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:workledger/core/constants/app_routes.dart';
import 'package:workledger/features/profile/presentation/profile_providers.dart';
import 'package:workledger/gen/app_localizations.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final activeProfile = ref.watch(activeProfileStreamProvider).valueOrNull;

    final items = <_MoreItem>[
      _MoreItem(
        icon: Icons.flash_on_outlined,
        title: l10n.quickAddAttendanceTitle,
        subtitle: l10n.quickAddAttendanceSubtitle,
        route: AppRoutes.attendanceQuickAdd,
      ),
      _MoreItem(
        icon: Icons.tune_outlined,
        title: l10n.settingsTitle,
        subtitle: l10n.moreSettingsSubtitle,
        route: AppRoutes.settings,
      ),
      _MoreItem(
        icon: Icons.assessment_outlined,
        title: l10n.reportsTitle,
        subtitle: l10n.moreReportsSubtitle,
        route: AppRoutes.reports,
      ),
      _MoreItem(
        icon: Icons.archive_outlined,
        title: l10n.archiveTitle,
        subtitle: l10n.moreArchiveSubtitle,
        route: AppRoutes.archive,
      ),
      _MoreItem(
        icon: Icons.swap_horiz_outlined,
        title: l10n.moreSwitchProfile,
        subtitle: activeProfile?.fullName ?? '',
        route: AppRoutes.profileList,
      ),
      _MoreItem(
        icon: Icons.edit_outlined,
        title: l10n.profileEditTitle,
        subtitle: activeProfile?.fullName ?? '',
        route: activeProfile != null
            ? '/profiles/edit/${activeProfile.id}'
            : AppRoutes.profileCreate,
      ),
      _MoreItem(
        icon: Icons.person_outlined,
        title: l10n.profileCreateAction,
        subtitle: l10n.moreCreateProfileSubtitle,
        route: AppRoutes.profileCreate,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.moreTabTitle),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 4),
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: theme.colorScheme.onPrimaryContainer),
              ),
              title: Text(item.title, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
              subtitle: item.subtitle.isNotEmpty ? Text(item.subtitle, style: theme.textTheme.bodySmall) : null,
              trailing: const Icon(Icons.chevron_right, size: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              onTap: () => context.push(item.route),
            ),
          );
        },
      ),
    );
  }
}

class _MoreItem {
  const _MoreItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.route,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String route;
}
