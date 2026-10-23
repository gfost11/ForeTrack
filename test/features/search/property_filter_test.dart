import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';

import '../../helpers/fixtures.dart';

void main() {
  final now = DateTime(2026, 10, 20);

  final auctionSoon = buildProperty(
    id: 'a',
    stage: PropertyStage.auction,
    openingBid: 150000,
    estimatedValue: 300000,
    estimatedEquity: 150000, // 50%
    auctionDate: DateTime(2026, 10, 24),
    addedAt: DateTime(2026, 8, 1),
  );
  final auctionLater = buildProperty(
    id: 'b',
    stage: PropertyStage.auction,
    openingBid: 250000,
    estimatedValue: 280000,
    estimatedEquity: 30000, // ~11%
    beds: 2,
    baths: 1,
    auctionDate: DateTime(2026, 12, 1),
    addedAt: DateTime(2026, 9, 15),
    city: 'Houston',
    state: 'TX',
    zip: '77008',
    county: 'Harris County',
  );
  final reo = buildProperty(
    id: 'c',
    stage: PropertyStage.bankOwned,
    openingBid: null,
    listPrice: 120000,
    estimatedValue: 160000,
    estimatedEquity: 40000, // 25%
    beds: 4,
    baths: 2.5,
    type: PropertyType.townhouse,
    addedAt: DateTime(2026, 10, 1),
  );
  final sold = buildProperty(
    id: 'd',
    stage: PropertyStage.soldRemoved,
    addedAt: DateTime(2026, 10, 10),
  );
  final all = [auctionSoon, auctionLater, reo, sold];

  List<String> ids(PropertyFilter f) =>
      PropertyFilterEngine.apply(all, f, now: now).map((p) => p.id).toList();

  group('stages', () {
    test('hides sold/removed by default', () {
      expect(ids(const PropertyFilter()), isNot(contains('d')));
    });

    test('shows sold/removed when explicitly selected', () {
      expect(ids(const PropertyFilter(stages: {PropertyStage.soldRemoved})), [
        'd',
      ]);
    });

    test('filters to selected stages', () {
      expect(ids(const PropertyFilter(stages: {PropertyStage.bankOwned})), [
        'c',
      ]);
    });
  });

  test('price range uses the headline price', () {
    // a: bid 150K, b: bid 250K, c: list 120K
    expect(ids(const PropertyFilter(minPrice: 130000, maxPrice: 200000)), [
      'a',
    ]);
  });

  test('a missing source price is not treated as a zero-dollar listing', () {
    final unknown = reo.copyWith(
      id: 'hud',
      estimatedValue: 0,
      listPrice: null,
      priceAvailable: false,
    );
    final matches = PropertyFilterEngine.apply([
      unknown,
    ], const PropertyFilter(maxPrice: 100000));
    expect(matches, isEmpty);
  });

  test('beds and baths are minimums', () {
    expect(ids(const PropertyFilter(minBeds: 4)), ['c']);
    expect(
      ids(const PropertyFilter(minBaths: 2, sort: SortOption.lowestPrice)),
      ['c', 'a'],
    );
  });

  test('property type', () {
    expect(ids(const PropertyFilter(propertyTypes: {PropertyType.townhouse})), [
      'c',
    ]);
  });

  test('auction date range is inclusive and excludes undated', () {
    final f = PropertyFilter(
      auctionFrom: DateTime(2026, 10, 20),
      auctionTo: DateTime(2026, 10, 24),
    );
    expect(ids(f), ['a']);
  });

  test('minimum equity percent', () {
    expect(
      ids(
        const PropertyFilter(
          minEquityPercent: 20,
          sort: SortOption.highestEquity,
        ),
      ),
      ['a', 'c'],
    );
  });

  group('query', () {
    test('matches city, ZIP and county case-insensitively', () {
      expect(ids(const PropertyFilter(query: 'HOUSTON')), ['b']);
      expect(ids(const PropertyFilter(query: '77008')), ['b']);
      expect(ids(const PropertyFilter(query: 'harris')), ['b']);
    });

    test('all tokens must match', () {
      expect(ids(const PropertyFilter(query: 'houston 70808')), isEmpty);
    });
  });

  group('sort', () {
    test('newest first by date added', () {
      expect(ids(const PropertyFilter()), ['c', 'b', 'a']);
    });

    test('auction soonest puts undated last', () {
      expect(ids(const PropertyFilter(sort: SortOption.auctionSoonest)), [
        'a',
        'b',
        'c',
      ]);
    });

    test('highest equity percent', () {
      expect(ids(const PropertyFilter(sort: SortOption.highestEquity)), [
        'a',
        'c',
        'b',
      ]);
    });

    test('lowest price', () {
      expect(ids(const PropertyFilter(sort: SortOption.lowestPrice)), [
        'c',
        'a',
        'b',
      ]);
    });
  });

  group('describe (active filter chips)', () {
    test('lists each criterion and removes it', () {
      const f = PropertyFilter(
        stages: {PropertyStage.auction},
        minPrice: 100000,
        maxPrice: 250000,
        minBeds: 3,
        minEquityPercent: 20,
      );
      final chips = f.describe();
      expect(chips.map((c) => c.label), [
        'Auction',
        r'$100K–$250K',
        '3+ beds',
        '20%+ equity',
      ]);
      expect(f.activeCount, 4);

      final withoutPrice = chips[1].remove();
      expect(withoutPrice.minPrice, isNull);
      expect(withoutPrice.maxPrice, isNull);
      expect(withoutPrice.activeCount, 3);
    });

    test('query and sort are not chips', () {
      const f = PropertyFilter(query: 'atlanta', sort: SortOption.lowestPrice);
      expect(f.describe(), isEmpty);
      expect(f.hasCriteria, isFalse);
    });

    test('round-trips through JSON (saved searches)', () {
      final f = PropertyFilter(
        query: 'baton rouge',
        stages: const {PropertyStage.auction, PropertyStage.bankOwned},
        propertyTypes: const {PropertyType.condo},
        auctionTo: DateTime.utc(2026, 11, 30),
        minBaths: 1.5,
        sort: SortOption.highestEquity,
      );
      expect(PropertyFilter.fromJson(f.toJson()), f);
    });
  });
}
