import '../../../core/errors.dart';
import '../../../core/utils/geo.dart';
import '../../search/domain/property_filter.dart';
import '../domain/property.dart';
import 'property_repository.dart';

/// Answers every [PropertyRepository] query from an in-memory dataset with
/// [PropertyFilterEngine]. Subclasses only say how to fetch the dataset.
///
/// With [reloadEvery], the dataset is fetched again once it is that old, so
/// a remote file that changes shows up in searches and alerts. A failed
/// reload keeps serving the last good data and retries on the next query.
abstract class InMemoryPropertyRepository implements PropertyRepository {
  InMemoryPropertyRepository({
    this.latency = Duration.zero,
    this.reloadEvery,
    bool Function()? isOffline,
    DateTime Function()? clock,
  }) : _isOffline = isOffline ?? (() => false),
       clock = clock ?? DateTime.now;

  final Duration latency;
  final Duration? reloadEvery;
  final bool Function() _isOffline;
  final DateTime Function() clock;

  /// The loaded dataset. Subclasses may change entries after loading.
  final Map<String, Property> byId = {};

  Future<void>? _loading;
  DateTime? _loadedAt;

  /// Fetches the full dataset. [byId] still holds the previous one, if any.
  Future<Iterable<Property>> fetchAll();

  Future<void> ensureLoaded() {
    final loadedAt = _loadedAt;
    if (reloadEvery != null &&
        loadedAt != null &&
        clock().difference(loadedAt) >= reloadEvery!) {
      _loadedAt = null;
      _loading = null;
    }
    return _loading ??= _load();
  }

  Future<void> _load() async {
    try {
      final fresh = await fetchAll();
      byId
        ..clear()
        ..addEntries(fresh.map((p) => MapEntry(p.id, p)));
      _loadedAt = clock();
    } catch (_) {
      _loading = null;
      if (byId.isEmpty) rethrow;
    }
  }

  Future<Iterable<Property>> _all() async {
    await ensureLoaded();
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    if (_isOffline()) throw const OfflineException();
    return byId.values;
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
      now: clock(),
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
      now: clock(),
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
      now: clock(),
    );
  }

  @override
  Future<Property?> getById(String id) async {
    await _all();
    return byId[id];
  }

  @override
  Future<List<Property>> getByIds(Iterable<String> ids) async {
    await _all();
    return [for (final id in ids) ?byId[id]];
  }

  @override
  Future<List<Property>> getUpdatesSince(DateTime since) async {
    final all = await _all();
    return all.where((p) => p.lastUpdated.isAfter(since)).toList()
      ..sort((a, b) => b.lastUpdated.compareTo(a.lastUpdated));
  }
}
