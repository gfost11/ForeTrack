import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/search/data/saved_search_repository.dart';
import '../../features/search/domain/saved_search.dart';
import '../../features/watchlist/data/watchlist_repository.dart';
import '../../features/watchlist/domain/watchlist_entry.dart';
import 'app_database.dart';

part 'database_providers.g.dart';

/// Override in tests with `AppDatabase(NativeDatabase.memory())`.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
WatchlistRepository watchlistRepository(Ref ref) =>
    WatchlistRepository(ref.watch(appDatabaseProvider));

@Riverpod(keepAlive: true)
SavedSearchRepository savedSearchRepository(Ref ref) =>
    SavedSearchRepository(ref.watch(appDatabaseProvider));

@riverpod
Stream<List<WatchlistEntry>> watchlistEntries(Ref ref) =>
    ref.watch(watchlistRepositoryProvider).watchAll();

@riverpod
Stream<bool> isSaved(Ref ref, String propertyId) =>
    ref.watch(watchlistRepositoryProvider).watchIsSaved(propertyId);

@riverpod
Stream<List<PropertyNote>> propertyNotes(Ref ref, String propertyId) =>
    ref.watch(watchlistRepositoryProvider).watchNotes(propertyId);

@riverpod
Stream<List<SavedSearch>> savedSearches(Ref ref) =>
    ref.watch(savedSearchRepositoryProvider).watchAll();
