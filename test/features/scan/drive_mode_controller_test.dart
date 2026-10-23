import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/services/location_service.dart';
import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/property/data/property_repository.dart';
import 'package:foretrackp1/features/property/domain/property.dart';
import 'package:foretrackp1/features/scan/application/drive_mode_controller.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';

import '../../helpers/fixtures.dart';

class _Location implements LocationService {
  final points = StreamController<GeoPoint>.broadcast();
  bool cancelled = false;
  @override
  Future<LocationAccess> checkAccess() async => LocationAccess.granted;
  @override
  Future<LocationAccess> requestAccess() async => LocationAccess.granted;
  @override
  Future<bool> openSettings() async => true;
  @override
  Future<GeoPoint> currentPosition() => throw UnimplementedError();
  @override
  Stream<GeoPoint> positionStream({int distanceFilterMeters = 25}) =>
      points.stream.asBroadcastStream(onCancel: (_) => cancelled = true);
}

class _Repository implements PropertyRepository {
  _Repository(this.properties);
  final List<Property> properties;
  int queries = 0;
  PropertyFilter? lastFilter;
  @override
  Future<List<Property>> searchByRadius(
    GeoPoint center,
    double radiusMiles, {
    PropertyFilter filter = const PropertyFilter(),
  }) async {
    queries++;
    lastFilter = filter;
    return properties;
  }

  @override
  Future<List<Property>> searchByBounds(
    GeoBounds bounds, {
    PropertyFilter filter = const PropertyFilter(),
  }) => throw UnimplementedError();
  @override
  Future<List<Property>> searchByQuery(
    String query, {
    PropertyFilter filter = const PropertyFilter(),
  }) => throw UnimplementedError();
  @override
  Future<Property?> getById(String id) => throw UnimplementedError();
  @override
  Future<List<Property>> getByIds(Iterable<String> ids) =>
      throw UnimplementedError();
  @override
  Future<List<Property>> getUpdatesSince(DateTime since) =>
      throw UnimplementedError();
}

void main() {
  test(
    'sorts nearby properties, throttles queries, and alerts once per id',
    () async {
      final location = _Location();
      final repository = _Repository([
        buildProperty(id: 'far', lat: 30.412),
        buildProperty(id: 'near', lat: 30.4102),
        buildProperty(id: 'out', lat: 30.42),
      ]);
      var now = DateTime(2026, 10, 22);
      var alerts = 0;
      final controller = DriveModeController(
        location: location,
        repository: repository,
        filter: const PropertyFilter(),
        hapticsEnabled: () => true,
        onProximity: () async => alerts++,
        clock: () => now,
      );
      await controller.start();
      const point = GeoPoint(lat: 30.41, lng: -91.14);
      await controller.processPosition(point);
      expect(controller.inRange.map((e) => e.property.id), ['near', 'far']);
      expect(alerts, 2);
      expect(repository.queries, 1);

      now = now.add(const Duration(seconds: 3));
      await controller.processPosition(
        const GeoPoint(lat: 30.414, lng: -91.14),
      );
      expect(repository.queries, 1);
      await controller.processPosition(
        const GeoPoint(lat: 30.414, lng: -91.14),
        force: true,
        filterOverride: const PropertyFilter(),
      );
      expect(repository.queries, 2);
      expect(repository.lastFilter, const PropertyFilter());
      now = now.add(const Duration(seconds: 6));
      await controller.processPosition(
        const GeoPoint(lat: 30.414, lng: -91.14),
      );
      expect(repository.queries, 2);
      expect(alerts, 2);
      controller.dispose();
      await Future<void>.delayed(Duration.zero);
      expect(location.cancelled, true);
      await location.points.close();
    },
  );
}
