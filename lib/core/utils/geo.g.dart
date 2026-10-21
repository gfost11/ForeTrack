// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GeoPoint _$GeoPointFromJson(Map<String, dynamic> json) => _GeoPoint(
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
);

Map<String, dynamic> _$GeoPointToJson(_GeoPoint instance) => <String, dynamic>{
  'lat': instance.lat,
  'lng': instance.lng,
};

_GeoBounds _$GeoBoundsFromJson(Map<String, dynamic> json) => _GeoBounds(
  north: (json['north'] as num).toDouble(),
  south: (json['south'] as num).toDouble(),
  east: (json['east'] as num).toDouble(),
  west: (json['west'] as num).toDouble(),
);

Map<String, dynamic> _$GeoBoundsToJson(_GeoBounds instance) =>
    <String, dynamic>{
      'north': instance.north,
      'south': instance.south,
      'east': instance.east,
      'west': instance.west,
    };
