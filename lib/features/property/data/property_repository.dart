import '../../../core/utils/geo.dart';
import '../../search/domain/property_filter.dart';
import '../domain/property.dart';

/// The only contract the UI depends on. Swap implementations (mock, paid API,
/// county CSV import) in `propertyRepositoryProvider` without touching any
/// screen.
///
/// Implementations should throw [OfflineException] when the network is
/// unreachable and [AppException] for other user-presentable failures.
abstract interface class PropertyRepository {
  /// Properties inside [bounds] matching [filter], sorted by `filter.sort`.
  Future<List<Property>> searchByBounds(
    GeoBounds bounds, {
    PropertyFilter filter = const PropertyFilter(),
  });

  /// Properties within [radiusMiles] of [center].
  Future<List<Property>> searchByRadius(
    GeoPoint center,
    double radiusMiles, {
    PropertyFilter filter = const PropertyFilter(),
  });

  /// Free-text search by address, city, ZIP, county or APN.
  Future<List<Property>> searchByQuery(
    String query, {
    PropertyFilter filter = const PropertyFilter(),
  });

  Future<Property?> getById(String id);

  /// Batch lookup (watchlist). Missing ids are omitted.
  Future<List<Property>> getByIds(Iterable<String> ids);

  /// Properties created or changed after [since] (alerts, watchlist sync).
  Future<List<Property>> getUpdatesSince(DateTime since);
}

/// Optional capability for demo data sources: produce realistic changes
/// (new filings, postponed auctions, REO conversions) so alerts can be
/// exercised without a live feed.
abstract interface class SimulatesMarketActivity {
  Future<List<Property>> simulateActivity();
}
