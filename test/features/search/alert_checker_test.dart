import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/app_database.dart';
import 'package:foretrackp1/core/services/notification_service.dart';
import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/property/data/property_repository.dart';
import 'package:foretrackp1/features/property/domain/property.dart';
import 'package:foretrackp1/features/search/application/alert_checker.dart';
import 'package:foretrackp1/features/search/data/saved_search_repository.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';
import 'package:foretrackp1/features/watchlist/data/watchlist_repository.dart';

import '../../helpers/fixtures.dart';

class _Notifier implements NotificationService {
  final messages = <String>[];
  @override
  Future<bool> initialize({void Function(String payload)? onTap}) async => true;
  @override
  Future<bool> requestPermission() async => true;
  @override
  Future<bool?> permissionEnabled() async => true;
  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async => messages.add(title);
}

class _Repository implements PropertyRepository, SimulatesMarketActivity {
  final original = buildProperty(id: 'original');
  final fresh = buildProperty(id: 'fresh');
  bool changed = false;
  List<Property> updates = [];

  @override
  Future<List<Property>> simulateActivity() async {
    changed = true;
    return [fresh];
  }

  @override
  Future<List<Property>> searchByQuery(
    String query, {
    PropertyFilter filter = const PropertyFilter(),
  }) async => [original, if (changed) fresh];
  @override
  Future<List<Property>> searchByRadius(
    GeoPoint center,
    double radiusMiles, {
    PropertyFilter filter = const PropertyFilter(),
  }) => searchByQuery('', filter: filter);
  @override
  Future<List<Property>> searchByBounds(
    GeoBounds bounds, {
    PropertyFilter filter = const PropertyFilter(),
  }) => searchByQuery('', filter: filter);
  @override
  Future<Property?> getById(String id) async => null;
  @override
  Future<List<Property>> getByIds(Iterable<String> ids) async => [];
  @override
  Future<List<Property>> getUpdatesSince(DateTime since) async => updates;
}

void main() {
  test('reports only new ids once and records unseen count', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final searches = SavedSearchRepository(db);
    final properties = _Repository();
    final notifier = _Notifier();
    await searches.create(
      name: 'Baton Rouge',
      filter: const PropertyFilter(query: 'Baton Rouge'),
      knownIds: ['original'],
    );
    final checker = AlertChecker(
      searches: searches,
      watchlist: WatchlistRepository(db),
      properties: properties,
      notifications: notifier,
      searchAlertsEnabled: () => true,
      watchlistAlertsEnabled: () => false,
      onDataChanged: () {},
    );
    final first = await checker.run(simulate: true);
    expect(first.newMatches, 1);
    expect(notifier.messages, ['1 new foreclosures · Baton Rouge']);
    expect((await searches.watchAll().first).single.unseenCount, 1);

    final second = await checker.run();
    expect(second.newMatches, 0);
    expect(notifier.messages.length, 1);
  });

  test('persisted last check lets a fresh checker report watchlist '
      'changes', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final watchlist = WatchlistRepository(db);
    final properties = _Repository();
    final notifier = _Notifier();
    await watchlist.save(properties.original);
    DateTime? stored;
    AlertChecker checker() => AlertChecker(
      searches: SavedSearchRepository(db),
      watchlist: watchlist,
      properties: properties,
      notifications: notifier,
      searchAlertsEnabled: () => false,
      watchlistAlertsEnabled: () => true,
      onDataChanged: () {},
      loadLastWatchCheck: () async => stored,
      saveLastWatchCheck: (t) async => stored = t,
    );

    // First ever run (e.g. in the app) only records the time.
    await checker().run();
    expect(stored, isNotNull);

    // A later run in a new isolate (background task) sees the change.
    properties.updates = [
      properties.original.copyWith(
        estimatedValue: properties.original.estimatedValue + 50000,
        openingBid: null,
        listPrice: null,
      ),
    ];
    final result = await checker().run();
    expect(result.watchlistChanges, 1);
    expect(notifier.messages, ['Watchlist property changed']);
  });
}
