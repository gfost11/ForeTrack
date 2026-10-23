import 'package:dio/dio.dart';

import '../../../core/errors.dart';
import '../../../core/utils/geo.dart';
import '../../search/domain/property_filter.dart';
import '../domain/property.dart';
import '../domain/property_stage.dart';
import 'property_repository.dart';

/// Public HUD FHA single-family REO inventory. This source covers bank-owned
/// homes only; it is a periodically updated snapshot, not live auction data.
class HudReoPropertyRepository implements PropertyRepository {
  HudReoPropertyRepository({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 20),
            ),
          );

  static const layerUrl =
      'https://services.arcgis.com/VTyQ9soqVukalItT/arcgis/rest/services/SF_REO/FeatureServer/0';
  static const sourceUrl =
      'https://hudgis-hud.opendata.arcgis.com/datasets/HUD::fha-single-family-reo-properties-for-sale';

  final Dio _dio;
  Future<List<Property>>? _loading;

  Future<List<Property>> _all() =>
      _loading ??= _fetch().catchError((Object error) {
        _loading = null;
        throw error;
      });

  Future<List<Property>> _fetch() async {
    try {
      final metadata =
          (await _dio.get<Map<String, dynamic>>(
            layerUrl,
            queryParameters: {'f': 'json'},
          )).data ??
          const <String, dynamic>{};
      final editInfo = metadata['editingInfo'];
      final milliseconds = editInfo is Map
          ? _num(editInfo['dataLastEditDate'])?.toInt()
          : null;
      final sourceAsOf = milliseconds == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(milliseconds, isUtc: true);
      final result = <Property>[];
      const pageSize = 1000;
      for (var offset = 0; ; offset += pageSize) {
        final data =
            (await _dio.get<Map<String, dynamic>>(
              '$layerUrl/query',
              queryParameters: {
                'where': '1=1',
                'outFields': 'OBJECTID,CASE_NUM,ADDRESS,CITY,STATE_CODE,DISPLAY_ZIP_CODE,MAP_LATITUDE,MAP_LONGITUDE,DATE_ACQUIRED',
                'returnGeometry': 'false',
                'resultOffset': offset,
                'resultRecordCount': pageSize,
                'f': 'json',
              },
            )).data ??
            const <String, dynamic>{};
        if (data['error'] != null) {
          throw const FormatException('HUD service returned an error');
        }
        final features = data['features'];
        if (features is! List) {
          throw const FormatException('HUD response has no features');
        }
        for (final raw in features) {
          // Skip malformed records rather than failing the whole dataset.
          final attributes = raw is Map ? raw['attributes'] : null;
          if (attributes is! Map) continue;
          final property = _map(attributes, sourceAsOf);
          if (property != null) result.add(property);
        }
        if (features.length < pageSize) break;
      }
      return result;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        throw const OfflineException();
      }
      throw AppException(
        'HUD property data is unavailable (${error.response?.statusCode ?? 'network error'}).',
      );
    } on FormatException {
      throw const AppException(
        'HUD returned property data in an unexpected format.',
      );
    }
  }

  /// Lenient readers: ArcGIS fields are untyped JSON, so a number may arrive
  /// as a string (or vice versa). Anything unusable reads as null or empty.
  static num? _num(Object? value) =>
      value is num ? value : (value is String ? num.tryParse(value) : null);

  static String _text(Object? value) => value?.toString().trim() ?? '';

  Property? _map(Map<dynamic, dynamic> data, DateTime? asOf) {
    final id = _text(data['OBJECTID']);
    final lat = _num(data['MAP_LATITUDE'])?.toDouble();
    final lng = _num(data['MAP_LONGITUDE'])?.toDouble();
    final street = _text(data['ADDRESS']);
    final city = _text(data['CITY']);
    final state = _text(data['STATE_CODE']);
    if (id.isEmpty ||
        lat == null ||
        lng == null ||
        !lat.isFinite ||
        !lng.isFinite ||
        lat < -90 ||
        lat > 90 ||
        lng < -180 ||
        lng > 180 ||
        street.isEmpty ||
        city.isEmpty ||
        state.isEmpty) {
      return null;
    }
    final acquiredMs = _num(data['DATE_ACQUIRED'])?.toInt();
    final acquired = acquiredMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(acquiredMs, isUtc: true);
    return Property(
      id: 'hud-reo-$id',
      address: Address(
        street: street,
        city: city,
        state: state,
        zip: (data['DISPLAY_ZIP_CODE'] ?? '').toString(),
        county: '',
      ),
      lat: lat,
      lng: lng,
      stage: PropertyStage.bankOwned,
      estimatedValue: 0,
      priceAvailable: false,
      sourceName: 'HUD FHA REO',
      sourceUrl: sourceUrl,
      sourceAsOf: asOf,
      caseNumber: data['CASE_NUM'] == null ? null : _text(data['CASE_NUM']),
      reoDate: acquired,
      lastUpdated: asOf ?? DateTime.now().toUtc(),
    );
  }

  @override
  Future<List<Property>> searchByBounds(
    GeoBounds bounds, {
    PropertyFilter filter = const PropertyFilter(),
  }) async => PropertyFilterEngine.apply(
    (await _all()).where((p) => bounds.contains(p.location)),
    filter,
  );

  @override
  Future<List<Property>> searchByRadius(
    GeoPoint center,
    double radiusMiles, {
    PropertyFilter filter = const PropertyFilter(),
  }) async {
    final bounds = GeoBounds.around(center, radiusMiles);
    return PropertyFilterEngine.apply(
      (await _all()).where(
        (p) =>
            bounds.contains(p.location) &&
            Geo.distanceMiles(center, p.location) <= radiusMiles,
      ),
      filter,
    );
  }

  @override
  Future<List<Property>> searchByQuery(
    String query, {
    PropertyFilter filter = const PropertyFilter(),
  }) async =>
      PropertyFilterEngine.apply(await _all(), filter.copyWith(query: query));

  @override
  Future<Property?> getById(String id) async {
    for (final property in await _all()) {
      if (property.id == id) return property;
    }
    return null;
  }

  @override
  Future<List<Property>> getByIds(Iterable<String> ids) async {
    final selected = ids.toSet();
    return (await _all()).where((p) => selected.contains(p.id)).toList();
  }

  @override
  Future<List<Property>> getUpdatesSince(DateTime since) async =>
      (await _all()).where((p) => p.lastUpdated.isAfter(since)).toList();
}
