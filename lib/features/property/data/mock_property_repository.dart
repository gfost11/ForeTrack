import 'dart:convert';
import 'dart:math' as math;

import '../domain/property.dart';
import '../domain/property_stage.dart';
import 'in_memory_property_repository.dart';
import 'property_repository.dart';

/// Serves the bundled sample dataset with realistic latency.
///
/// Dates in the JSON are relative to its `generatedAt` stamp; on load they are
/// shifted forward in whole weeks so auctions stay upcoming (and keep their
/// real-world weekday cadence) no matter when the app runs.
class MockPropertyRepository extends InMemoryPropertyRepository
    implements SimulatesMarketActivity {
  MockPropertyRepository({
    required this._loadJson,
    super.latency = const Duration(milliseconds: 450),
    super.isOffline,
    super.clock,
    math.Random? random,
  }) : _random = random ?? math.Random();

  final Future<String> Function() _loadJson;
  final math.Random _random;

  int _generated = 0;

  @override
  Future<Iterable<Property>> fetchAll() async {
    final raw = jsonDecode(await _loadJson()) as Map<String, dynamic>;
    final generatedAt = DateTime.parse(raw['generatedAt'] as String);
    final days = clock().difference(generatedAt).inDays;
    final shift = Duration(days: days > 0 ? (days ~/ 7) * 7 : 0);

    return [
      for (final item in raw['properties'] as List<dynamic>)
        switch (Property.fromJson(item as Map<String, dynamic>)) {
          final p when shift == Duration.zero => p,
          final p => _shift(p, shift),
        },
    ];
  }

  Property _shift(Property p, Duration d) {
    DateTime? s(DateTime? t) => t?.add(d);
    return p.copyWith(
      defaultDate: s(p.defaultDate),
      auctionDate: s(p.auctionDate),
      reoDate: s(p.reoDate),
      lastUpdated: p.lastUpdated.add(d),
      statusHistory: [
        for (final e in p.statusHistory) e.copyWith(date: e.date.add(d)),
      ],
    );
  }

  /// Adds one new pre-foreclosure filing near an existing property and
  /// applies one status change (postponement or REO conversion).
  @override
  Future<List<Property>> simulateActivity() async {
    await ensureLoaded();
    final now = clock();
    final changed = <Property>[];
    final pool = byId.values.toList()..sort((a, b) => a.id.compareTo(b.id));

    // 1. A new filing.
    final anchor = pool[_random.nextInt(pool.length)];
    _generated++;
    final value =
        ((anchor.estimatedValue * (0.85 + _random.nextDouble() * 0.3)) / 1000)
            .round() *
        1000;
    final equity =
        (value * (0.15 + _random.nextDouble() * 0.4) / 500).round() * 500;
    final fresh = anchor.copyWith(
      id: 'new-${now.millisecondsSinceEpoch}-$_generated',
      address: anchor.address.copyWith(
        street:
            '${100 + _random.nextInt(8800)} ${anchor.address.street.split(' ').skip(1).join(' ')}',
      ),
      lat: anchor.lat + (_random.nextDouble() - 0.5) * 0.01,
      lng: anchor.lng + (_random.nextDouble() - 0.5) * 0.01,
      stage: PropertyStage.preForeclosure,
      estimatedValue: value,
      estimatedEquity: equity,
      openingBid: null,
      listPrice: null,
      defaultDate: now,
      auctionDate: null,
      reoDate: null,
      lastUpdated: now,
      statusHistory: [
        StatusEvent(
          date: now,
          stage: PropertyStage.preForeclosure,
          title: 'Notice of default recorded',
        ),
      ],
    );
    byId[fresh.id] = fresh;
    changed.add(fresh);

    // 2. A status change on an upcoming auction.
    final auctions = pool
        .where((p) => p.stage == PropertyStage.auction && p.auctionDate != null)
        .toList();
    if (auctions.isNotEmpty) {
      final p = auctions[_random.nextInt(auctions.length)];
      final Property updated;
      if (_random.nextBool()) {
        final moved = p.auctionDate!.add(
          Duration(days: 7 * (1 + _random.nextInt(3))),
        );
        updated = p.copyWith(
          auctionDate: moved,
          lastUpdated: now,
          statusHistory: [
            ...p.statusHistory,
            StatusEvent(
              date: now,
              stage: PropertyStage.auction,
              title: 'Auction date postponed',
            ),
          ],
        );
      } else {
        final list = (p.estimatedValue * 0.9 / 1000).round() * 1000;
        updated = p.copyWith(
          stage: PropertyStage.bankOwned,
          reoDate: now,
          listPrice: list,
          estimatedEquity: p.estimatedValue - list,
          lastUpdated: now,
          statusHistory: [
            ...p.statusHistory,
            StatusEvent(
              date: now,
              stage: PropertyStage.bankOwned,
              title: 'Reverted to lender at auction',
            ),
          ],
        );
      }
      byId[p.id] = updated;
      changed.add(updated);
    }
    return changed;
  }
}
