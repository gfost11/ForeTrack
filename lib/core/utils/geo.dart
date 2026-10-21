import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'geo.freezed.dart';
part 'geo.g.dart';

/// A plain lat/lng pair, independent of any map package so the data layer
/// never depends on UI libraries.
@freezed
abstract class GeoPoint with _$GeoPoint {
  const factory GeoPoint({required double lat, required double lng}) =
      _GeoPoint;

  factory GeoPoint.fromJson(Map<String, dynamic> json) =>
      _$GeoPointFromJson(json);
}

/// Axis-aligned lat/lng rectangle.
@freezed
abstract class GeoBounds with _$GeoBounds {
  const GeoBounds._();

  const factory GeoBounds({
    required double north,
    required double south,
    required double east,
    required double west,
  }) = _GeoBounds;

  factory GeoBounds.fromJson(Map<String, dynamic> json) =>
      _$GeoBoundsFromJson(json);

  /// Bounding box that fully contains a circle of [radiusMiles].
  factory GeoBounds.around(GeoPoint center, double radiusMiles) {
    final dLat = radiusMiles / Geo.milesPerDegreeLat;
    final dLng =
        radiusMiles /
        (Geo.milesPerDegreeLat * math.cos(center.lat * math.pi / 180));
    return GeoBounds(
      north: center.lat + dLat,
      south: center.lat - dLat,
      east: center.lng + dLng,
      west: center.lng - dLng,
    );
  }

  bool contains(GeoPoint p) =>
      p.lat <= north && p.lat >= south && p.lng <= east && p.lng >= west;

  GeoPoint get center =>
      GeoPoint(lat: (north + south) / 2, lng: (east + west) / 2);
}

abstract final class Geo {
  static const double earthRadiusMiles = 3958.8;
  static const double milesPerDegreeLat = 69.0;

  /// Great-circle distance in miles.
  static double distanceMiles(GeoPoint a, GeoPoint b) {
    final dLat = _rad(b.lat - a.lat);
    final dLng = _rad(b.lng - a.lng);
    final h =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(_rad(a.lat)) *
            math.cos(_rad(b.lat)) *
            math.pow(math.sin(dLng / 2), 2);
    return 2 * earthRadiusMiles * math.asin(math.sqrt(h.toDouble()));
  }

  static double _rad(double deg) => deg * math.pi / 180;
}
