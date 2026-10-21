import 'package:dio/dio.dart';

import '../../../core/errors.dart';
import '../../../core/utils/geo.dart';
import '../../search/domain/property_filter.dart';
import '../domain/property.dart';
import 'property_repository.dart';

/// Template for a real foreclosure data provider over HTTP.
///
/// It assumes a REST API returning `{"properties": [...]}` in ForeTrack's own
/// JSON shape. For a vendor with a different schema, keep this class and
/// change [_parse] (or add a DTO + mapper) — nothing in the UI changes.
/// See README › "Plugging in a real data provider".
class ApiPropertyRepository implements PropertyRepository {
  ApiPropertyRepository({required this._dio});

  /// Convenience constructor with sensible defaults and an API key header.
  factory ApiPropertyRepository.withBaseUrl(String baseUrl, {String? apiKey}) {
    return ApiPropertyRepository(
      dio: Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Authorization': ?(apiKey == null ? null : 'Bearer $apiKey'),
          },
        ),
      ),
    );
  }

  final Dio _dio;

  @override
  Future<List<Property>> searchByBounds(
    GeoBounds bounds, {
    PropertyFilter filter = const PropertyFilter(),
  }) => _list('/properties', {
    'bbox': '${bounds.west},${bounds.south},${bounds.east},${bounds.north}',
    ..._filterParams(filter),
  });

  @override
  Future<List<Property>> searchByRadius(
    GeoPoint center,
    double radiusMiles, {
    PropertyFilter filter = const PropertyFilter(),
  }) => _list('/properties', {
    'lat': center.lat,
    'lng': center.lng,
    'radius_mi': radiusMiles,
    ..._filterParams(filter),
  });

  @override
  Future<List<Property>> searchByQuery(
    String query, {
    PropertyFilter filter = const PropertyFilter(),
  }) => _list('/properties/search', {'q': query, ..._filterParams(filter)});

  @override
  Future<Property?> getById(String id) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>('/properties/$id');
      return Property.fromJson(res.data!);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw _map(e);
    }
  }

  @override
  Future<List<Property>> getByIds(Iterable<String> ids) {
    if (ids.isEmpty) return Future.value(const []);
    return _list('/properties', {'ids': ids.join(',')});
  }

  @override
  Future<List<Property>> getUpdatesSince(DateTime since) =>
      _list('/properties/updates', {'since': since.toUtc().toIso8601String()});

  Future<List<Property>> _list(String path, Map<String, Object?> params) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: {
          for (final e in params.entries)
            if (e.value != null) e.key: e.value,
        },
      );
      return _parse(res.data ?? const {});
    } on DioException catch (e) {
      throw _map(e);
    }
  }

  List<Property> _parse(Map<String, dynamic> body) => [
    for (final item in body['properties'] as List<dynamic>? ?? const [])
      Property.fromJson(item as Map<String, dynamic>),
  ];

  Map<String, Object?> _filterParams(PropertyFilter f) => {
    if (f.stages.isNotEmpty) 'stage': f.stages.map((s) => s.name).join(','),
    'min_price': f.minPrice,
    'max_price': f.maxPrice,
    'min_beds': f.minBeds,
    'min_baths': f.minBaths,
    if (f.propertyTypes.isNotEmpty)
      'type': f.propertyTypes.map((t) => t.name).join(','),
    'auction_from': f.auctionFrom?.toIso8601String(),
    'auction_to': f.auctionTo?.toIso8601String(),
    'min_equity_pct': f.minEquityPercent,
    'sort': f.sort.name,
  };

  AppException _map(DioException e) => switch (e.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.sendTimeout => const OfflineException(),
    _ => AppException(
      'The property service returned an error (${e.response?.statusCode ?? 'unknown'}).',
    ),
  };
}
