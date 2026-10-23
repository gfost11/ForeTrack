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
      final editInfo = metadata['editingInfo'] as Map<String, dynamic>?;
      final milliseconds = editInfo?['dataLastEditDate'] as int?;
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
        final features = data['features'] as List<dynamic>?;
        if (features == null) {
          throw const FormatException('HUD response has no features');
        }
        for (final raw in features) {
          final feature = raw as Map<String, dynamic>;
          final attributes = feature['attributes'] as Map<String, dynamic>?;
          if (attributes == null) continue;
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

  Property? _map(Map<String, dynamic> data, DateTime? asOf) {
    final id = data['OBJECTID'];
    final lat = (data['MAP_LATITUDE'] as num?)?.toDouble();
    final lng = (data['MAP_LONGITUDE'] as num?)?.toDouble();
    final street = (data['ADDRESS'] as String?)?.trim() ?? '';
    final city = (data['CITY'] as String?)?.trim() ?? '';
    final state = (data['STATE_CODE'] as String?)?.trim() ?? '';
    if (id == null ||
        lat == null ||
        lng == null ||
        lat < -90 ||
        lat > 90 ||
        lng < -180 ||
        lng > 180 ||
        street.isEmpty ||
        city.isEmpty ||
        state.isEmpty) {
      return null;
    }
    final acquiredMs = data['DATE_ACQUIRED'] as int?;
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
      caseNumber: (data['CASE_NUM'] as String?)?.trim(),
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
