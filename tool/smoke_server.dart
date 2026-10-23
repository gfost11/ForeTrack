import 'dart:convert';
import 'dart:io';

import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/property/data/api_property_repository.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';

import '../server/foretrack_server.dart';

Future<void> main() async {
  final server = ForeTrackServer(
    loadJson: () => File('assets/data/properties.json').readAsString(),
  );
  final listener = await server.listen(port: 0);
  final base = 'http://127.0.0.1:${listener.port}';
  final client = HttpClient();
  try {
    final health = await _get(client, '$base/health');
    _check(health.statusCode == 200, 'health endpoint');
    _check(health.body['data'] == 'synthetic', 'data label');

    final repository = ApiPropertyRepository.withBaseUrl(base);
    final all = await repository.searchByQuery('');
    _check(all.length >= 100, 'full dataset through app API client');

    final atlanta = await repository.searchByQuery('Atlanta');
    _check(atlanta.isNotEmpty, 'search endpoint');
    _check(
      atlanta.every((p) => p.address.city == 'Atlanta'),
      'search filtering',
    );

    final first = atlanta.first;
    _check(
      (await repository.getById(first.id))?.id == first.id,
      'property detail',
    );
    _check(
      (await repository.getByIds([first.id])).single.id == first.id,
      'watchlist lookup',
    );
    _check(
      (await repository.searchByRadius(
        first.location,
        1,
        filter: const PropertyFilter(),
      )).isNotEmpty,
      'radius search',
    );
    _check(
      (await repository.searchByBounds(
        GeoBounds(
          north: first.lat + 0.1,
          south: first.lat - 0.1,
          east: first.lng + 0.1,
          west: first.lng - 0.1,
        ),
      )).isNotEmpty,
      'bounds search',
    );
    final bad = await _get(client, '$base/properties?bbox=oops');
    _check(bad.statusCode == 400, 'invalid query response');
    final missing = await _get(client, '$base/properties/missing-id');
    _check(missing.statusCode == 404, 'missing property response');
    stdout.writeln('Server smoke test passed');
  } finally {
    client.close(force: true);
    await listener.close(force: true);
  }
}

void _check(bool condition, String label) {
  if (!condition) throw StateError('Failed: $label');
}

Future<({int statusCode, Map<String, dynamic> body})> _get(
  HttpClient client,
  String url,
) async {
  final request = await client.getUrl(Uri.parse(url));
  final response = await request.close();
  final body = jsonDecode(await utf8.decoder.bind(response).join());
  return (statusCode: response.statusCode, body: body as Map<String, dynamic>);
}
