import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../property/domain/property.dart';
import '../../property/domain/property_stage.dart';
import '../domain/watchlist_entry.dart';

/// Local persistence for saved properties, their tags and personal notes.
/// Returns domain models so nothing above this layer depends on drift.
class WatchlistRepository {
  WatchlistRepository(this._db);

  final AppDatabase _db;

  /// Suggested quick tags shown in the tag editor.
  static const suggestedTags = [
    'Drive by',
    'Call trustee',
    'Research title',
    'Make offer',
    'Comps needed',
  ];

  Stream<List<WatchlistEntry>> watchAll() =>
      (_db.select(_db.watchlistEntries)
            ..orderBy([(t) => OrderingTerm.desc(t.savedAt)]))
          .watch()
          .map((rows) => rows.map(_entry).toList());

  Stream<bool> watchIsSaved(String propertyId) =>
      (_db.select(_db.watchlistEntries)
            ..where((t) => t.propertyId.equals(propertyId)))
          .watchSingleOrNull()
          .map((row) => row != null);

  Future<void> save(Property p, {DateTime? now}) => _db
      .into(_db.watchlistEntries)
      .insertOnConflictUpdate(
        WatchlistEntriesCompanion.insert(
          propertyId: p.id,
          savedAt: now ?? DateTime.now(),
          snapshotStage: p.stage.name,
          snapshotAuctionDate: Value(p.auctionDate),
          snapshotPrice: Value(p.headlinePrice),
        ),
      );

  Future<void> remove(String propertyId) => (_db.delete(
    _db.watchlistEntries,
  )..where((t) => t.propertyId.equals(propertyId))).go();

  /// Saves or removes; returns true if the property is now saved.
  Future<bool> toggle(Property p) async {
    final existing = await (_db.select(
      _db.watchlistEntries,
    )..where((t) => t.propertyId.equals(p.id))).getSingleOrNull();
    if (existing != null) {
      await remove(p.id);
      return false;
    }
    await save(p);
    return true;
  }

  /// Marks the property's current state as seen, clearing change indicators.
  Future<void> acknowledge(Property p) =>
      (_db.update(
        _db.watchlistEntries,
      )..where((t) => t.propertyId.equals(p.id))).write(
        WatchlistEntriesCompanion(
          snapshotStage: Value(p.stage.name),
          snapshotAuctionDate: Value(p.auctionDate),
          snapshotPrice: Value(p.headlinePrice),
        ),
      );

  Future<void> setTags(String propertyId, List<String> tags) =>
      (_db.update(_db.watchlistEntries)
            ..where((t) => t.propertyId.equals(propertyId)))
          .write(WatchlistEntriesCompanion(tags: Value(tags)));

  // Notes ---------------------------------------------------------------------

  Stream<List<PropertyNote>> watchNotes(String propertyId) =>
      (_db.select(_db.propertyNotes)
            ..where((t) => t.propertyId.equals(propertyId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch()
          .map((rows) => rows.map(_note).toList());

  /// Latest note per property, for list previews.
  Stream<Map<String, PropertyNote>> watchLatestNotes() =>
      (_db.select(
        _db.propertyNotes,
      )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch().map((rows) {
        final out = <String, PropertyNote>{};
        for (final r in rows) {
          out.putIfAbsent(r.propertyId, () => _note(r));
        }
        return out;
      });

  Future<int> addNote(String propertyId, String body, {DateTime? now}) => _db
      .into(_db.propertyNotes)
      .insert(
        PropertyNotesCompanion.insert(
          propertyId: propertyId,
          body: body.trim(),
          createdAt: now ?? DateTime.now(),
        ),
      );

  Future<void> deleteNote(int noteId) =>
      (_db.delete(_db.propertyNotes)..where((t) => t.id.equals(noteId))).go();

  static WatchlistEntry _entry(WatchlistEntryRow r) => WatchlistEntry(
    propertyId: r.propertyId,
    savedAt: r.savedAt,
    snapshotStage: PropertyStage.values.firstWhere(
      (s) => s.name == r.snapshotStage,
      orElse: () => PropertyStage.preForeclosure,
    ),
    snapshotAuctionDate: r.snapshotAuctionDate,
    snapshotPrice: r.snapshotPrice,
    tags: r.tags,
  );

  static PropertyNote _note(NoteRow r) => PropertyNote(
    id: r.id,
    propertyId: r.propertyId,
    body: r.body,
    createdAt: r.createdAt,
  );
}
