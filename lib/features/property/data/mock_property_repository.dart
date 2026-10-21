import 'dart:convert';
import 'dart:math' as math;

import '../../../core/errors.dart';
import '../../../core/utils/geo.dart';
import '../../search/domain/property_filter.dart';
import '../domain/property.dart';
import '../domain/property_stage.dart';
import 'property_repository.dart';

/// Serves the bundled sample dataset with realistic latency.
///
/// Dates in the JSON are relative to its `generatedAt` stamp; on load they are
/// shifted forward in whole weeks so auctions stay upcoming (and keep their
/// real-world weekday cadence) no matter when the app runs.
class MockPropertyRepository
    implements PropertyRepository, SimulatesMarketActivity {
  MockPropertyRepository({
    required this._loadJson,
    this.latency = const Duration(milliseconds: 450),
    bool Function()? isOffline,
    DateTime Function()? clock,
    math.Random? random,
  }) : _isOffline = isOffline ?? (() => false),
       _clock = clock ?? DateTime.now,
       _random = random ?? math.Random();

  final Future<String> Function() _loadJson;
  final Duration latency;
  final bool Function() _isOffline;
  final DateTime Function() _clock;
  final math.Random _random;

  final Map<String, Property> _byId = {};
  Future<void>? _loading;
  int _generated = 0;

  Future<void> _ensureLoaded() => _loading ??= _load();

  Future<void> _load() async {
    final raw = jsonDecode(await _loadJson()) as Map<String, dynamic>;
    final generatedAt = DateTime.parse(raw['generatedAt'] as String);
    final days = _clock().difference(generatedAt).inDays;
    final shift = Duration(days: days > 0 ? (days ~/ 7) * 7 : 0);

    for (final item in raw['properties'] as List<dynamic>) {
      final p = Property.fromJson(item as Map<String, dynamic>);
      _byId[p.id] = shift == Duration.zero ? p : _shift(p, shift);
    }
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

  Future<Iterable<Property>> _all() async {
    await _ensureLoaded();
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    if (_isOffline()) throw const OfflineException();
    return _byId.values;
  }

  @override
  Future<List<Property>> searchByBounds(
    GeoBounds bounds, {
    PropertyFilter filter = const PropertyFilter(),
  }) async {
    final all = await _all();
    return PropertyFilterEngine.apply(
      all.where((p) => bounds.contains(p.location)),
      filter,
      now: _clock(),
    );
  }

  @override
  Future<List<Property>> searchByRadius(
    GeoPoint center,
    double radiusMiles, {
    PropertyFilter filter = const PropertyFilter(),
  }) async {
    final all = await _all();
    final box = GeoBounds.around(center, radiusMiles);
    return PropertyFilterEngine.apply(
      all.where(
        (p) =>
            box.contains(p.location) &&
            Geo.distanceMiles(center, p.location) <= radiusMiles,
      ),
      filter,
      now: _clock(),
    );
  }

  @override
  Future<List<Property>> searchByQuery(
    String query, {
    PropertyFilter filter = const PropertyFilter(),
  }) async {
    final all = await _all();
    return PropertyFilterEngine.apply(
      all,
      filter.copyWith(query: query),
      now: _clock(),
    );
  }

  @override
  Future<Property?> getById(String id) async {
    final all = await _all();
    for (final p in all) {
      if (p.id == id) return p;
    }
    return null;
  }

  @override
  Future<List<Property>> getByIds(Iterable<String> ids) async {
    await _all();
    return [for (final id in ids) ?_byId[id]];
  }

  @override
  Future<List<Property>> getUpdatesSince(DateTime since) async {
    final all = await _all();
    return all.where((p) => p.lastUpdated.isAfter(since)).toList()
      ..sort((a, b) => b.lastUpdated.compareTo(a.lastUpdated));
  }

  /// Adds one new pre-foreclosure filing near an existing property and
  /// applies one status change (postponement or REO conversion).
  @override
  Future<List<Property>> simulateActivity() async {
    await _ensureLoaded();
    final now = _clock();
    final changed = <Property>[];
    final pool = _byId.values.toList()..sort((a, b) => a.id.compareTo(b.id));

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
    _byId[fresh.id] = fresh;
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
      _byId[p.id] = updated;
      changed.add(updated);
    }
    return changed;
  }
}
