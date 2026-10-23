import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/geo.dart';
import '../domain/property_filter.dart';
import '../domain/saved_search.dart';

/// Local persistence for saved filter + area combinations.
/// Returns domain models so nothing above this layer depends on drift.
class SavedSearchRepository {
  SavedSearchRepository(this._db);

  final AppDatabase _db;

  Stream<List<SavedSearch>> watchAll() =>
      (_db.select(_db.savedSearches)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch()
          .map((rows) => rows.map(_toDomain).toList());

  Future<List<SavedSearch>> getAlertEnabled() async {
    final rows = await (_db.select(
      _db.savedSearches,
    )..where((t) => t.alertsEnabled.equals(true))).get();
    return rows.map(_toDomain).toList();
  }

  /// [knownIds] should be the ids that currently match, so only properties
  /// appearing *after* saving raise alerts.
  Future<int> create({
    required String name,
    required PropertyFilter filter,
    GeoPoint? center,
    double? radiusMiles,
    bool alertsEnabled = true,
    List<String> knownIds = const [],
    DateTime? now,
  }) {
    assert(
      (center == null) == (radiusMiles == null),
      'center and radiusMiles must be set together',
    );
    final at = now ?? DateTime.now();
    return _db
        .into(_db.savedSearches)
        .insert(
          SavedSearchesCompanion.insert(
            name: name,
            filter: filter,
            centerLat: Value(center?.lat),
            centerLng: Value(center?.lng),
            radiusMiles: Value(radiusMiles),
            alertsEnabled: Value(alertsEnabled),
            createdAt: at,
            lastCheckedAt: Value(at),
            knownIds: Value(knownIds),
          ),
        );
  }

  Future<void> delete(int id) =>
      (_db.delete(_db.savedSearches)..where((t) => t.id.equals(id))).go();

  Future<void> rename(int id, String name) =>
      _write(id, SavedSearchesCompanion(name: Value(name)));

  Future<void> setAlertsEnabled(int id, bool enabled) =>
      _write(id, SavedSearchesCompanion(alertsEnabled: Value(enabled)));

  /// Records an alert check: the full set of matching ids, and how many
  /// new matches to add to the unseen badge.
  Future<void> recordCheck(
    int id, {
    required List<String> knownIds,
    required int newMatches,
    DateTime? now,
  }) async {
    final row = await (_db.select(
      _db.savedSearches,
    )..where((t) => t.id.equals(id))).getSingle();
    await _write(
      id,
      SavedSearchesCompanion(
        knownIds: Value(knownIds),
        lastCheckedAt: Value(now ?? DateTime.now()),
        unseenCount: Value(row.unseenCount + newMatches),
      ),
    );
  }

  Future<void> markSeen(int id) =>
      _write(id, const SavedSearchesCompanion(unseenCount: Value(0)));

  /// Rebase a search when the app switches between sample and HUD datasets.
  Future<void> resetBaseline(int id, List<String> knownIds, {DateTime? now}) =>
      _write(
        id,
        SavedSearchesCompanion(
          knownIds: Value(knownIds),
          unseenCount: const Value(0),
          lastCheckedAt: Value(now ?? DateTime.now()),
        ),
      );

  Future<void> _write(int id, SavedSearchesCompanion c) =>
      (_db.update(_db.savedSearches)..where((t) => t.id.equals(id))).write(c);

  static SavedSearch _toDomain(SavedSearchRow r) => SavedSearch(
    id: r.id,
    name: r.name,
    filter: r.filter,
    center: r.centerLat != null && r.centerLng != null
        ? GeoPoint(lat: r.centerLat!, lng: r.centerLng!)
        : null,
    radiusMiles: r.radiusMiles,
    alertsEnabled: r.alertsEnabled,
    createdAt: r.createdAt,
    lastCheckedAt: r.lastCheckedAt,
    knownIds: r.knownIds,
    unseenCount: r.unseenCount,
  );
}
