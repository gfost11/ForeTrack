import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/state_views.dart';
import '../../scan/application/scan_controller.dart';
import '../application/active_filter.dart';
import '../application/search_controller.dart';
import '../domain/saved_search.dart';

class SavedSearchesList extends ConsumerWidget {
  const SavedSearchesList({super.key});

  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    SavedSearch search,
  ) async {
    ref.read(activePropertyFilterProvider.notifier).set(search.filter);
    if (search.hasArea) {
      await ref
          .read(scanControllerProvider.notifier)
          .scanRadius(search.center!, radiusMiles: search.radiusMiles);
      if (context.mounted) context.go(Routes.scan);
    } else {
      ref.read(searchQueryProvider.notifier).set(search.filter.query);
      if (context.mounted) context.go(Routes.search);
    }
    await ref.read(savedSearchRepositoryProvider).markSeen(search.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searches = ref.watch(savedSearchesProvider);
    return searches.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => ErrorState(
        error: e,
        onRetry: () => ref.invalidate(savedSearchesProvider),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const EmptyState(
            title: 'No saved searches yet',
            message: 'Save a search to track new matches and alerts.',
          );
        }
        return ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final search = items[index];
            final labels = search.filter
                .describe()
                .map((f) => f.label)
                .toList();
            final summary = [
              if (search.hasArea) 'Within ${search.radiusMiles} mi',
              if (search.filter.query.isNotEmpty) search.filter.query,
              ...labels,
            ].join(' · ');
            return Dismissible(
              key: ValueKey('saved-search-${search.id}'),
              direction: DismissDirection.endToStart,
              background: const ColoredBox(
                color: Colors.red,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Icon(AppIcons.delete),
                  ),
                ),
              ),
              onDismissed: (_) =>
                  ref.read(savedSearchRepositoryProvider).delete(search.id),
              child: ListTile(
                minVerticalPadding: 12,
                title: Text(search.name),
                subtitle: Text(summary.isEmpty ? 'All properties' : summary),
                leading: search.unseenCount > 0
                    ? CircleAvatar(child: Text('${search.unseenCount}'))
                    : const Icon(AppIcons.search),
                trailing: IconButton(
                  tooltip: search.alertsEnabled
                      ? 'Turn off alerts'
                      : 'Turn on alerts',
                  icon: Icon(
                    search.alertsEnabled ? AppIcons.bellActive : AppIcons.bell,
                  ),
                  onPressed: () => ref
                      .read(savedSearchRepositoryProvider)
                      .setAlertsEnabled(search.id, !search.alertsEnabled),
                ),
                onTap: () => _open(context, ref, search),
              ),
            );
          },
        );
      },
    );
  }
}
