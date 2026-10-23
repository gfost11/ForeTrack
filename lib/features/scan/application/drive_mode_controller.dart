import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/services/location_service.dart';
import '../../../core/utils/geo.dart';
import '../../property/data/property_repository.dart';
import '../../property/domain/property.dart';
import '../../search/domain/property_filter.dart';

class NearbyProperty {
  const NearbyProperty(this.property, this.distanceMiles, this.isNew);
  final Property property;
  final double distanceMiles;
  final bool isNew;
}

/// One controller per Drive Mode visit. Closing it cancels GPS updates.
class DriveModeController extends ChangeNotifier {
  DriveModeController({
    required this.location,
    required this.repository,
    required this.filter,
    required this.hapticsEnabled,
    required this.onProximity,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final LocationService location;
  final PropertyRepository repository;
  final PropertyFilter filter;
  final bool Function() hapticsEnabled;
  final Future<void> Function() onProximity;
  final DateTime Function() _clock;

  StreamSubscription<GeoPoint>? _subscription;
  final _seenIds = <String>{};
  final _newAt = <String, DateTime>{};
  GeoPoint? _lastQueryPosition;
  DateTime? _lastUpdate;
  int _generation = 0;
  bool _disposed = false;

  LocationAccess? access;
  GeoPoint? position;
  List<NearbyProperty> inRange = const [];
  Object? error;
  bool running = false;

  Future<void> start() async {
    if (running) return;
    try {
      access = await location.requestAccess();
      if (_disposed) return;
      notifyListeners();
      if (access != LocationAccess.granted) return;
      running = true;
      notifyListeners();
      _subscription = location
          .positionStream(distanceFilterMeters: 25)
          .listen(
            (point) => unawaited(processPosition(point)),
            onError: (Object e) {
              error = e;
              notifyListeners();
            },
          );
    } catch (e) {
      if (_disposed) return;
      error = e;
      notifyListeners();
    }
  }

  Future<void> processPosition(
    GeoPoint point, {
    bool force = false,
    PropertyFilter? filterOverride,
  }) async {
    if (_disposed) return;
    final now = _clock();
    if (!force &&
        _lastUpdate != null &&
        now.difference(_lastUpdate!) < const Duration(seconds: 5)) {
      return;
    }
    _lastUpdate = now;
    position = point;
    if (!force &&
        _lastQueryPosition != null &&
        Geo.distanceMiles(_lastQueryPosition!, point) < 0.06214) {
      notifyListeners();
      return;
    }
    _lastQueryPosition = point;
    final request = ++_generation;
    try {
      final candidates = await repository.searchByRadius(
        point,
        0.5,
        filter: filterOverride ?? filter,
      );
      if (_disposed || request != _generation) return;
      final nearby = <NearbyProperty>[];
      for (final property in candidates) {
        final miles = Geo.distanceMiles(point, property.location);
        if (miles > 0.25) continue;
        final firstSeen = _seenIds.add(property.id);
        if (firstSeen) {
          _newAt[property.id] = now;
          if (hapticsEnabled()) unawaited(onProximity());
        }
        nearby.add(
          NearbyProperty(
            property,
            miles,
            now.difference(
                  _newAt[property.id] ?? now.subtract(const Duration(days: 1)),
                ) <
                const Duration(seconds: 10),
          ),
        );
      }
      nearby.sort((a, b) => a.distanceMiles.compareTo(b.distanceMiles));
      inRange = nearby;
      error = null;
      notifyListeners();
    } catch (e) {
      if (_disposed || request != _generation) return;
      error = e;
      notifyListeners();
    }
  }

  Future<void> openSettings() => location.openSettings().then((_) {});

  @override
  void dispose() {
    _disposed = true;
    _generation++;
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}
