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
/// reload keeps serving the last good data and retries after [retryDelay].
abstract class InMemoryPropertyRepository implements PropertyRepository {
  /// Wait after a failed reload, so an unreachable host doesn't make every
  /// query wait out a network timeout.
  static const retryDelay = Duration(minutes: 1);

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
  DateTime? _retryAt;

  /// Fetches the full dataset. [byId] still holds the previous one, if any.
  Future<Iterable<Property>> fetchAll();

  Future<void> ensureLoaded() {
    final loadedAt = _loadedAt;
    final retryAt = _retryAt;
    final now = clock();
    if (reloadEvery != null &&
        loadedAt != null &&
        now.difference(loadedAt) >= reloadEvery! &&
        (retryAt == null || !now.isBefore(retryAt))) {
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
      _retryAt = null;
    } catch (_) {
      if (byId.isEmpty) {
        _loading = null;
        rethrow;
      }
      // Keep serving the last good data (this completed load stays cached)
      // and only try the network again after a pause.
      _retryAt = clock().add(retryDelay);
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
