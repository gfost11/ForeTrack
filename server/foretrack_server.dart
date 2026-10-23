import 'dart:convert';
import 'dart:io';

import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/property/data/mock_property_repository.dart';
import 'package:foretrackp1/features/property/domain/property.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';

/// Local demo API. It serves the same synthetic dataset as the bundled app.
class ForeTrackServer {
  ForeTrackServer({required Future<String> Function() loadJson})
    : _properties = MockPropertyRepository(
        loadJson: loadJson,
        latency: Duration.zero,
      );

  final MockPropertyRepository _properties;

  Future<HttpServer> listen({InternetAddress? address, int port = 8080}) async {
    final server = await HttpServer.bind(
      address ?? InternetAddress.loopbackIPv4,
      port,
    );
    server.listen(_handle);
    return server;
  }

  Future<void> _handle(HttpRequest request) async {
    final response = request.response;
    response.headers
      ..contentType = ContentType.json
      ..set('Access-Control-Allow-Origin', '*')
      ..set('Access-Control-Allow-Methods', 'GET, OPTIONS')
      ..set('Access-Control-Allow-Headers', 'Content-Type, Authorization');

    if (request.method == 'OPTIONS') {
      response.statusCode = HttpStatus.noContent;
      await response.close();
      return;
    }
    if (request.method != 'GET') {
      await _send(response, HttpStatus.methodNotAllowed, {
        'error': 'Only GET is supported',
      });
      return;
    }

    try {
      final uri = request.uri;
      final path = uri.path;
      if (path == '/health') {
        await _send(response, HttpStatus.ok, {
          'status': 'ok',
          'data': 'synthetic',
        });
        return;
      }

      if (path == '/properties/updates') {
        final since = DateTime.tryParse(uri.queryParameters['since'] ?? '');
        if (since == null) throw const FormatException('Invalid since');
        await _sendProperties(response, _properties.getUpdatesSince(since));
        return;
      }
      if (path == '/properties/search') {
        final filter = _filter(uri);
        await _sendProperties(
          response,
          _properties.searchByQuery(
            uri.queryParameters['q'] ?? '',
            filter: filter,
          ),
        );
        return;
      }
      if (path == '/properties') {
        final q = uri.queryParameters;
        final filter = _filter(uri);
        if (q.containsKey('ids')) {
          await _sendProperties(
            response,
            _properties.getByIds(
              q['ids']!.split(',').where((id) => id.isNotEmpty),
            ),
          );
          return;
        }
        if (q.containsKey('bbox')) {
          final values = q['bbox']!.split(',').map(double.parse).toList();
          if (values.length != 4) {
            throw const FormatException('bbox needs west,south,east,north');
          }
          await _sendProperties(
            response,
            _properties.searchByBounds(
              GeoBounds(
                west: values[0],
                south: values[1],
                east: values[2],
                north: values[3],
              ),
              filter: filter,
            ),
          );
          return;
        }
        if (q.containsKey('lat') || q.containsKey('lng')) {
          final lat = double.parse(q['lat'] ?? '');
          final lng = double.parse(q['lng'] ?? '');
          final radius = double.parse(q['radius_mi'] ?? '');
          if (radius <= 0) throw const FormatException('Invalid radius_mi');
          await _sendProperties(
            response,
            _properties.searchByRadius(
              GeoPoint(lat: lat, lng: lng),
              radius,
              filter: filter,
            ),
          );
          return;
        }
        await _sendProperties(
          response,
          _properties.searchByQuery('', filter: filter),
        );
        return;
      }
      if (path.startsWith('/properties/')) {
        final id = path.substring('/properties/'.length);
        final property = await _properties.getById(id);
        await _send(
          response,
          property == null ? HttpStatus.notFound : HttpStatus.ok,
          property?.toJson() ?? {'error': 'Property not found'},
        );
        return;
      }
      await _send(response, HttpStatus.notFound, {'error': 'Route not found'});
    } on FormatException catch (error) {
      await _send(response, HttpStatus.badRequest, {'error': error.message});
    } catch (error) {
      stderr.writeln('Request failed: $error');
      await _send(response, HttpStatus.internalServerError, {
        'error': 'Internal server error',
      });
    }
  }

  PropertyFilter _filter(Uri uri) {
    final q = uri.queryParameters;
    int? integer(String key) => q[key] == null ? null : int.parse(q[key]!);
    double? number(String key) => q[key] == null ? null : double.parse(q[key]!);
    DateTime? date(String key) {
      if (q[key] == null) return null;
      return DateTime.tryParse(q[key]!) ??
          (throw FormatException('Invalid $key'));
    }

    final stages = {
      for (final value in (q['stage'] ?? '').split(','))
        if (value.isNotEmpty) _stage(value),
    };
    final types = {
      for (final value in (q['type'] ?? '').split(','))
        if (value.isNotEmpty) _type(value),
    };
    return PropertyFilter(
      stages: stages,
      minPrice: integer('min_price'),
      maxPrice: integer('max_price'),
      minBeds: integer('min_beds'),
      minBaths: number('min_baths'),
      propertyTypes: types,
      auctionFrom: date('auction_from'),
      auctionTo: date('auction_to'),
      minEquityPercent: number('min_equity_pct'),
      sort: SortOption.values.firstWhere(
        (value) => value.name == (q['sort'] ?? 'newest'),
        orElse: () => throw const FormatException('Invalid sort'),
      ),
    );
  }

  PropertyStage _stage(String name) => switch (name) {
    'preForeclosure' || 'pre_foreclosure' => PropertyStage.preForeclosure,
    'auction' => PropertyStage.auction,
    'bankOwned' || 'bank_owned' => PropertyStage.bankOwned,
    'soldRemoved' || 'sold_removed' => PropertyStage.soldRemoved,
    _ => throw FormatException('Invalid stage: $name'),
  };

  PropertyType _type(String name) => switch (name) {
    'singleFamily' || 'single_family' => PropertyType.singleFamily,
    'condo' => PropertyType.condo,
    'townhouse' => PropertyType.townhouse,
    'multiFamily' || 'multi_family' => PropertyType.multiFamily,
    'land' => PropertyType.land,
    _ => throw FormatException('Invalid type: $name'),
  };

  Future<void> _sendProperties(
    HttpResponse response,
    Future<List<Property>> properties,
  ) async {
    await _send(response, HttpStatus.ok, {
      'properties': [for (final p in await properties) p.toJson()],
    });
  }

  Future<void> _send(
    HttpResponse response,
    int status,
    Map<String, dynamic> body,
  ) async {
    response.statusCode = status;
    response.write(jsonEncode(body));
    await response.close();
  }
}
