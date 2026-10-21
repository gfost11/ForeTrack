import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../errors.dart';
import '../utils/geo.dart';

part 'location_service.g.dart';

enum LocationAccess { granted, denied, deniedForever, serviceDisabled }

/// Thin wrapper over the platform location APIs so features can be tested
/// and Drive Mode can be fed a simulated route.
abstract interface class LocationService {
  Future<LocationAccess> checkAccess();
  Future<LocationAccess> requestAccess();

  /// Current position. Throws [LocationException] if unavailable.
  Future<GeoPoint> currentPosition();

  /// Battery-conscious stream: updates only after moving [distanceFilterMeters].
  Stream<GeoPoint> positionStream({int distanceFilterMeters = 25});

  Future<bool> openSettings();
}

class GeolocatorLocationService implements LocationService {
  const GeolocatorLocationService();

  @override
  Future<LocationAccess> checkAccess() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return LocationAccess.serviceDisabled;
    }
    return _map(await Geolocator.checkPermission());
  }

  @override
  Future<LocationAccess> requestAccess() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return LocationAccess.serviceDisabled;
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return _map(permission);
  }

  @override
  Future<GeoPoint> currentPosition() async {
    final access = await requestAccess();
    switch (access) {
      case LocationAccess.granted:
        break;
      case LocationAccess.serviceDisabled:
        throw const LocationException('Location services are turned off.');
      case LocationAccess.deniedForever:
        throw const LocationException(
          'Location access is blocked. Enable it in Settings to see properties near you.',
          permanentlyDenied: true,
        );
      case LocationAccess.denied:
        throw const LocationException('Location permission was not granted.');
    }
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 12),
      ),
    );
    return GeoPoint(lat: pos.latitude, lng: pos.longitude);
  }

  @override
  Stream<GeoPoint> positionStream({int distanceFilterMeters = 25}) {
    return Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        // "High" rather than "best" keeps GPS power in check while driving.
        accuracy: LocationAccuracy.high,
        distanceFilter: distanceFilterMeters,
      ),
    ).map((p) => GeoPoint(lat: p.latitude, lng: p.longitude));
  }

  @override
  Future<bool> openSettings() => Geolocator.openAppSettings();

  LocationAccess _map(LocationPermission p) => switch (p) {
    LocationPermission.always ||
    LocationPermission.whileInUse => LocationAccess.granted,
    LocationPermission.deniedForever => LocationAccess.deniedForever,
    _ => LocationAccess.denied,
  };
}

@Riverpod(keepAlive: true)
LocationService locationService(Ref ref) => const GeolocatorLocationService();

/// Most recent known user position (null until location is obtained).
@Riverpod(keepAlive: true)
class LastKnownLocation extends _$LastKnownLocation {
  @override
  GeoPoint? build() => null;

  void update(GeoPoint p) => state = p;
}
