import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/search/domain/property_filter.dart';

part 'app_database.g.dart';

/// Saved properties. The `snapshot*` columns hold the property's state when
/// the user last looked at it; diffing them against fresh data produces the
/// "Auction date moved" / "Now bank-owned" indicators.
@DataClassName('WatchlistEntryRow')
class WatchlistEntries extends Table {
  TextColumn get propertyId => text()();
  DateTimeColumn get savedAt => dateTime()();

  /// `PropertyStage.name` at last acknowledgement.
  TextColumn get snapshotStage => text()();
  DateTimeColumn get snapshotAuctionDate => dateTime().nullable()();

  /// `Property.headlinePrice` at last acknowledgement.
  IntColumn get snapshotPrice => integer().nullable()();

  /// User tags, e.g. "Drive by", "Call trustee".
  TextColumn get tags => text()
      .map(const StringListConverter())
      .withDefault(const Constant('[]'))();

  @override
  Set<Column<Object>> get primaryKey => {propertyId};
}

/// Personal notes. Independent of the watchlist so a note can be added to
/// any property.
@DataClassName('NoteRow')
class PropertyNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get propertyId => text()();
  TextColumn get body => text()();
  DateTimeColumn get createdAt => dateTime()();
}

/// A saved filter + area combination that can raise alerts.
@DataClassName('SavedSearchRow')
class SavedSearches extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();

  /// Full filter including the free-text query (city, ZIP...).
  TextColumn get filter => text().map(const PropertyFilterConverter())();

  /// Optional circular map area. All three are set together or all null.
  RealColumn get centerLat => real().nullable()();
  RealColumn get centerLng => real().nullable()();
  RealColumn get radiusMiles => real().nullable()();

  BoolColumn get alertsEnabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastCheckedAt => dateTime().nullable()();

  /// Property ids already seen for this search; anything new triggers an
  /// alert.
  TextColumn get knownIds => text()
      .map(const StringListConverter())
      .withDefault(const Constant('[]'))();

  /// Count of matches found since the user last opened this search.
  IntColumn get unseenCount => integer().withDefault(const Constant(0))();
}

@DriftDatabase(tables: [WatchlistEntries, PropertyNotes, SavedSearches])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'foretrack',
              // The background alert task opens the database too.
              native: const DriftNativeOptions(shareAcrossIsolates: true),
            ),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await m.createIndex(
        Index(
          'notes_by_property',
          'CREATE INDEX notes_by_property ON property_notes (property_id)',
        ),
      );
    },
  );
}

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>).cast<String>();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}

class PropertyFilterConverter extends TypeConverter<PropertyFilter, String> {
  const PropertyFilterConverter();

  @override
  PropertyFilter fromSql(String fromDb) =>
      PropertyFilter.fromJson(jsonDecode(fromDb) as Map<String, dynamic>);

  @override
  String toSql(PropertyFilter value) => jsonEncode(value.toJson());
}
