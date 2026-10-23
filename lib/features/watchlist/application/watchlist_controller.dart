import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_providers.dart';
import '../../property/data/property_providers.dart';
import '../../property/domain/property.dart';
import '../domain/watchlist_entry.dart';

part 'watchlist_controller.g.dart';

class TrackedProperty {
  const TrackedProperty(this.entry, this.property);

  final WatchlistEntry entry;
  final Property property;
  WatchlistChanges get changes => entry.changesSince(property);
}

class WatchlistSnapshot {
  const WatchlistSnapshot(this.items, this.unavailableIds);

  final List<TrackedProperty> items;

  /// Saved ids the data source did not return in the same fetch as [items],
  /// e.g. after switching between sample and HUD builds.
  final List<String> unavailableIds;
}

@riverpod
Future<WatchlistSnapshot> watchlistSnapshot(Ref ref) async {
  final entries = await ref.watch(watchlistEntriesProvider.future);
  ref.watch(dataRevisionProvider);
  if (entries.isEmpty) return const WatchlistSnapshot([], []);
  final properties = await ref
      .watch(propertyRepositoryProvider)
      .getByIds(entries.map((entry) => entry.propertyId));
  final byId = {for (final property in properties) property.id: property};
  return WatchlistSnapshot(
    [
      for (final entry in entries)
        if (byId[entry.propertyId] case final property?)
          TrackedProperty(entry, property),
    ],
    [
      for (final entry in entries)
        if (!byId.containsKey(entry.propertyId)) entry.propertyId,
    ],
  );
}

@riverpod
Future<List<TrackedProperty>> watchlistItems(Ref ref) async =>
    (await ref.watch(watchlistSnapshotProvider.future)).items;

@riverpod
Future<int> unseenWatchlistCount(Ref ref) async =>
    (await ref.watch(watchlistItemsProvider.future))
        .where((item) => item.changes.any)
        .length;

@riverpod
Stream<Map<String, PropertyNote>> latestWatchlistNotes(Ref ref) =>
    ref.watch(watchlistRepositoryProvider).watchLatestNotes();
