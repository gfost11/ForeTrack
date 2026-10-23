import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/app_database.dart';
import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/search/data/saved_search_repository.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';
import 'package:foretrackp1/features/watchlist/data/watchlist_repository.dart';

import '../../helpers/fixtures.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  group('WatchlistRepository', () {
    test('toggle saves then removes', () async {
      final repo = WatchlistRepository(db);
      final p = buildProperty(id: 'x1');

      expect(await repo.toggle(p), isTrue);
      expect(await repo.watchIsSaved('x1').first, isTrue);
      expect((await repo.watchAll().first).single.propertyId, 'x1');

      expect(await repo.toggle(p), isFalse);
      expect(await repo.watchIsSaved('x1').first, isFalse);
    });

    test('snapshot diff detects stage, auction and price changes', () async {
      final repo = WatchlistRepository(db);
      final saved = buildProperty(
        id: 'x2',
        auctionDate: DateTime.utc(2026, 11, 3),
        openingBid: 200000,
      );
      await repo.save(saved);

      final entry = (await repo.watchAll().first).single;
      expect(entry.changesSince(saved).any, isFalse);

      final moved = saved.copyWith(auctionDate: DateTime.utc(2026, 12, 1));
      expect(entry.changesSince(moved).auctionDateChanged, isTrue);

      final reo = saved.copyWith(
        stage: PropertyStage.bankOwned,
        listPrice: 190000,
      );
      final changes = entry.changesSince(reo);
      expect(changes.stageChanged, isTrue);
      expect(changes.previousStage, PropertyStage.auction);
      expect(changes.priceChanged, isTrue);

      await repo.acknowledge(reo);
      final updated = (await repo.watchAll().first).single;
      expect(updated.changesSince(reo).any, isFalse);
    });

    test('tags and notes', () async {
      final repo = WatchlistRepository(db);
      await repo.save(buildProperty(id: 'x3'));
      await repo.setTags('x3', ['Drive by', 'Call trustee']);
      expect((await repo.watchAll().first).single.tags, [
        'Drive by',
        'Call trustee',
      ]);

      await repo.addNote(
        'x3',
        '  Roof looks new  ',
        now: DateTime(2026, 10, 1),
      );
      final id = await repo.addNote(
        'x3',
        'Vacant?',
        now: DateTime(2026, 10, 2),
      );
      final notes = await repo.watchNotes('x3').first;
      expect(notes.map((n) => n.body), ['Vacant?', 'Roof looks new']);
      expect((await repo.watchLatestNotes().first)['x3']!.body, 'Vacant?');

      await repo.deleteNote(id);
      expect((await repo.watchNotes('x3').first).single.body, 'Roof looks new');
    });
  });

  group('SavedSearchRepository', () {
    test('stores filter and area, tracks checks and unseen count', () async {
      final repo = SavedSearchRepository(db);
      final id = await repo.create(
        name: 'BR auctions',
        filter: const PropertyFilter(
          query: 'baton rouge',
          stages: {PropertyStage.auction},
        ),
        center: const GeoPoint(lat: 30.43, lng: -91.12),
        radiusMiles: 5,
        knownIds: ['a', 'b'],
      );

      var saved = (await repo.watchAll().first).single;
      expect(saved.name, 'BR auctions');
      expect(saved.filter.stages, {PropertyStage.auction});
      expect(saved.hasArea, isTrue);
      expect(saved.knownIds, ['a', 'b']);
      expect(await repo.getAlertEnabled(), hasLength(1));

      await repo.recordCheck(id, knownIds: ['a', 'b', 'c'], newMatches: 1);
      saved = (await repo.watchAll().first).single;
      expect(saved.unseenCount, 1);
      expect(saved.knownIds, ['a', 'b', 'c']);

      await repo.resetBaseline(id, ['hud-reo-1']);
      saved = (await repo.watchAll().first).single;
      expect(saved.unseenCount, 0);
      expect(saved.knownIds, ['hud-reo-1']);

      await repo.markSeen(id);
      await repo.setAlertsEnabled(id, false);
      saved = (await repo.watchAll().first).single;
      expect(saved.unseenCount, 0);
      expect(await repo.getAlertEnabled(), isEmpty);

      await repo.delete(id);
      expect(await repo.watchAll().first, isEmpty);
    });
  });
}
