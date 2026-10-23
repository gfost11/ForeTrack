import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_chips.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/property_card.dart';
import '../../../core/widgets/segmented_control.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../property/domain/property_stage.dart';
import '../../search/presentation/saved_searches_list.dart';
import '../application/watchlist_controller.dart';
import 'widgets/tag_editor_sheet.dart';

class WatchlistScreen extends ConsumerStatefulWidget {
  const WatchlistScreen({super.key, this.showSearches = false});

  final bool showSearches;

  @override
  ConsumerState<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends ConsumerState<WatchlistScreen> {
  late var _segment = widget.showSearches ? 1 : 0;
  String? _tag;

  @override
  void didUpdateWidget(covariant WatchlistScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showSearches && !oldWidget.showSearches) _segment = 1;
  }

  Future<void> _editTags(TrackedProperty item) async {
    final tags = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => TagEditorSheet(initial: item.entry.tags),
    );
    if (!mounted) return;
    if (tags != null) {
      await ref
          .read(watchlistRepositoryProvider)
          .setTags(item.property.id, tags);
    }
  }

  Future<void> _open(TrackedProperty item) async {
    if (item.changes.any) {
      await ref.read(watchlistRepositoryProvider).acknowledge(item.property);
    }
    if (!mounted) return;
    await context.push<void>(
      Routes.property(item.property.id),
      extra: propertyHeroTag('watchlist', item.property.id),
    );
  }

  Future<void> _markAllSeen(List<TrackedProperty> items) async {
    for (final item in items.where((item) => item.changes.any)) {
      await ref.read(watchlistRepositoryProvider).acknowledge(item.property);
    }
  }

  Future<void> _remove(TrackedProperty item) async {
    await ref.read(watchlistRepositoryProvider).remove(item.property.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Removed from Watchlist'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () =>
              ref.read(watchlistRepositoryProvider).save(item.property),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final snapshot = ref.watch(watchlistSnapshotProvider);
    final items = snapshot.whenData((s) => s.items);
    final searches = ref.watch(savedSearchesProvider).value ?? const [];
    final count = ref.watch(watchlistEntriesProvider).value?.length ?? 0;
    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                AppSpacing.lg,
                AppSpacing.gutter,
                AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Watchlist',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      if (_segment == 0 &&
                          items.value?.any((item) => item.changes.any) == true)
                        PopupMenuButton<String>(
                          tooltip: 'Watchlist actions',
                          icon: const Icon(AppIcons.more),
                          onSelected: (value) {
                            if (value == 'seen') _markAllSeen(items.value!);
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'seen',
                              child: Text('Mark all as seen'),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppSegmentedControl<int>(
                    segments: [
                      Segment(0, 'Saved ($count)', icon: AppIcons.watchlist),
                      Segment(
                        1,
                        'Searches (${searches.length})',
                        icon: AppIcons.search,
                      ),
                    ],
                    selected: _segment,
                    onChanged: (value) => setState(() => _segment = value),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _segment == 1
                  ? const SavedSearchesList()
                  : snapshot.when(
                      loading: () => const SkeletonList(),
                      error: (error, _) => ErrorState(
                        error: error,
                        onRetry: () =>
                            ref.invalidate(watchlistSnapshotProvider),
                      ),
                      data: _savedList,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _savedList(WatchlistSnapshot snapshot) {
    // Both lists come from one fetch, so a just-saved property can't be
    // reported as unavailable while its details are still loading.
    final items = snapshot.items;
    final unavailableIds = snapshot.unavailableIds;
    if (items.isEmpty) {
      return Column(
        children: [
          if (unavailableIds.isNotEmpty) _unavailableNotice(unavailableIds),
          Expanded(
            child: EmptyState(
              title: 'No available saved properties',
              message:
                  'Save properties while browsing the map or search results.',
              actionLabel: 'Open the map',
              onAction: () => context.go(Routes.scan),
            ),
          ),
        ],
      );
    }
    final allTags = {for (final item in items) ...item.entry.tags}.toList()
      ..sort();
    final selected = _tag;
    final visible = selected == null
        ? items
        : items.where((item) => item.entry.tags.contains(selected)).toList();
    final notes = ref.watch(latestWatchlistNotesProvider).value ?? const {};
    return Column(
      children: [
        if (unavailableIds.isNotEmpty) _unavailableNotice(unavailableIds),
        if (allTags.isNotEmpty)
          SizedBox(
            height: 54,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutter,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: AppFilterChip(
                    label: 'All',
                    selected: selected == null,
                    onSelected: (_) => setState(() => _tag = null),
                  ),
                ),
                for (final tag in allTags)
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: AppFilterChip(
                      label: tag,
                      selected: selected == tag,
                      onSelected: (_) => setState(() => _tag = tag),
                    ),
                  ),
              ],
            ),
          ),
        Expanded(
          child: visible.isEmpty
              ? EmptyState(
                  title: 'No properties with this tag',
                  message: 'Choose another tag to see saved properties.',
                  actionLabel: 'Show all',
                  onAction: () => setState(() => _tag = null),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.gutter,
                    AppSpacing.sm,
                    AppSpacing.gutter,
                    AppSpacing.xxl,
                  ),
                  itemCount: visible.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.md),
                  itemBuilder: (context, index) => _card(
                    visible[index],
                    notes[visible[index].property.id]?.body,
                  ),
                ),
        ),
      ],
    );
  }

  Widget _unavailableNotice(List<String> ids) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        '${ids.length} saved ${ids.length == 1 ? 'property is' : 'properties are'} unavailable in this data source',
      ),
      subtitle: const Text(
        'This can happen after switching between sample and HUD builds.',
      ),
      trailing: TextButton(
        onPressed: () async {
          for (final id in ids) {
            await ref.read(watchlistRepositoryProvider).remove(id);
          }
        },
        child: const Text('Remove'),
      ),
    ),
  );

  Widget _card(TrackedProperty item, String? latestNote) {
    final property = item.property;
    final hero = propertyHeroTag('watchlist', property.id);
    return Dismissible(
      key: ValueKey(property.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        color: context.palette.danger,
        child: const Icon(AppIcons.delete),
      ),
      confirmDismiss: (_) async {
        await _remove(item);
        return false;
      },
      child: GestureDetector(
        onLongPress: () => _editTags(item),
        child: PropertyCard(
          property: property,
          compact: true,
          heroTag: hero,
          isSaved: true,
          onTap: () => _open(item),
          onToggleSave: () => _remove(item),
          footer: _footer(item, latestNote),
        ),
      ),
    );
  }

  Widget _footer(TrackedProperty item, String? latestNote) {
    final property = item.property;
    final changes = item.changes;
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              if (changes.stageChanged)
                TagPill(
                  label: switch (property.stage) {
                    PropertyStage.preForeclosure => 'Now pre-foreclosure',
                    PropertyStage.auction => 'Now at auction',
                    PropertyStage.bankOwned => 'Now bank-owned',
                    PropertyStage.soldRemoved => 'Sold / removed',
                  },
                  color: palette.stageForeground(property.stage),
                ),
              if (changes.auctionDateChanged)
                TagPill(
                  label: property.auctionDate == null
                      ? 'Auction date removed'
                      : 'Auction date moved · ${Formatters.shortDate(property.auctionDate)}',
                ),
              if (changes.priceChanged && changes.previousPrice != null)
                TagPill(
                  label: property.headlinePrice < changes.previousPrice!
                      ? 'Price dropped ${Formatters.moneyCompact(changes.previousPrice! - property.headlinePrice)}'
                      : 'Price up ${Formatters.moneyCompact(property.headlinePrice - changes.previousPrice!)}',
                ),
              for (final tag in item.entry.tags) TagPill(label: tag),
            ],
          ),
          if (latestNote != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              latestNote,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: palette.textSecondary),
            ),
          ],
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _editTags(item),
              icon: const Icon(AppIcons.tag, size: 16),
              label: const Text('Edit tags'),
            ),
          ),
        ],
      ),
    );
  }
}
