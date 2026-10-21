import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/errors.dart';
import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/property/data/mock_property_repository.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';

import '../../helpers/fixtures.dart';

void main() {
  late bool offline;

  MockPropertyRepository repo({DateTime? now, int seed = 1}) =>
      MockPropertyRepository(
        loadJson: loadDatasetJson,
        latency: Duration.zero,
        isOffline: () => offline,
        clock: () => now ?? datasetNow,
        random: math.Random(seed),
      );

  setUp(() => offline = false);

  group('dataset', () {
    test('loads ~150 properties across three metros', () async {
      final all = await repo().getUpdatesSince(DateTime.utc(2000));
      expect(all.length, 150);
      expect(all.map((p) => p.address.state).toSet(), {'LA', 'TX', 'GA'});
      expect(all.map((p) => p.id).toSet().length, 150, reason: 'unique ids');
    });

    test('every stage is represented', () async {
      final all = await repo().getUpdatesSince(DateTime.utc(2000));
      expect(all.map((p) => p.stage).toSet(), PropertyStage.values.toSet());
    });
  });

  group('searchByBounds', () {
    test('returns only properties inside the bounds', () async {
      const bounds = GeoBounds(
        north: 30.50,
        south: 30.35,
        east: -91.05,
        west: -91.20,
      );
      final results = await repo().searchByBounds(bounds);
      expect(results, isNotEmpty);
      expect(results.every((p) => bounds.contains(p.location)), isTrue);
    });

    test('applies the filter', () async {
      const bounds = GeoBounds(north: 31, south: 29, east: -90, west: -92);
      final results = await repo().searchByBounds(
        bounds,
        filter: const PropertyFilter(stages: {PropertyStage.auction}),
      );
      expect(results, isNotEmpty);
      expect(results.every((p) => p.stage == PropertyStage.auction), isTrue);
    });
  });

  group('searchByRadius', () {
    test('respects the radius', () async {
      const center = GeoPoint(lat: 29.76, lng: -95.37); // Houston
      final results = await repo().searchByRadius(center, 10);
      expect(results, isNotEmpty);
      for (final p in results) {
        expect(Geo.distanceMiles(center, p.location), lessThanOrEqualTo(10));
      }
    });
  });

  group('searchByQuery', () {
    test('matches city', () async {
      final results = await repo().searchByQuery('atlanta');
      expect(results, isNotEmpty);
      expect(results.every((p) => p.address.city == 'Atlanta'), isTrue);
    });

    test('matches ZIP', () async {
      final results = await repo().searchByQuery('77008');
      expect(results, isNotEmpty);
      expect(results.every((p) => p.address.zip == '77008'), isTrue);
    });

    test('matches county / parish', () async {
      final results = await repo().searchByQuery('dekalb');
      expect(results, isNotEmpty);
      expect(results.every((p) => p.address.county == 'DeKalb County'), isTrue);
    });

    test('returns nothing for an unknown place', () async {
      expect(await repo().searchByQuery('zzzz nowhere'), isEmpty);
    });
  });

  group('getById / getByIds', () {
    test('finds a property by id', () async {
      final p = await repo().getById('la-0001');
      expect(p, isNotNull);
      expect(p!.address.state, 'LA');
    });

    test('returns null for a missing id', () async {
      expect(await repo().getById('nope'), isNull);
    });

    test('getByIds skips missing ids and keeps order', () async {
      final list = await repo().getByIds(['tx-0060', 'nope', 'la-0001']);
      expect(list.map((p) => p.id), ['tx-0060', 'la-0001']);
    });
  });

  group('getUpdatesSince', () {
    test('returns only newer properties, newest first', () async {
      final since = datasetNow.subtract(const Duration(days: 2));
      final results = await repo().getUpdatesSince(since);
      expect(results, isNotEmpty);
      expect(results.every((p) => p.lastUpdated.isAfter(since)), isTrue);
      for (var i = 1; i < results.length; i++) {
        expect(
          results[i - 1].lastUpdated.isAfter(results[i].lastUpdated) ||
              results[i - 1].lastUpdated == results[i].lastUpdated,
          isTrue,
        );
      }
    });
  });

  test(
    'shifts dates forward in whole weeks so data never goes stale',
    () async {
      final later = datasetNow.add(
        const Duration(days: 23),
      ); // 3 weeks + 2 days
      final original = await repo().getById('la-0001');
      final shifted = await repo(now: later).getById('la-0001');
      expect(
        shifted!.lastUpdated.difference(original!.lastUpdated),
        const Duration(days: 21),
      );
    },
  );

  test(
    'simulateActivity adds a new filing visible to getUpdatesSince',
    () async {
      final r = repo();
      final changed = await r.simulateActivity();
      expect(changed, isNotEmpty);
      expect(changed.first.stage, PropertyStage.preForeclosure);

      final updates = await r.getUpdatesSince(
        datasetNow.subtract(const Duration(seconds: 1)),
      );
      expect(updates.map((p) => p.id), containsAll(changed.map((p) => p.id)));
    },
  );

  test('throws OfflineException when offline', () async {
    offline = true;
    expect(
      () => repo().searchByQuery('atlanta'),
      throwsA(isA<OfflineException>()),
    );
  });
}
