import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/features/property/data/hud_reo_property_repository.dart';

/// Serves the layer metadata, then a single page of [features].
class _HudAdapter implements HttpClientAdapter {
  _HudAdapter(this.features);
  final List<Object?> features;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = options.path.endsWith('/query')
        ? {'features': features}
        : {
            'editingInfo': {'dataLastEditDate': 1760000000000},
          };
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> _record(Map<String, Object?> overrides) => {
  'attributes': {
    'OBJECTID': 1,
    'CASE_NUM': '221-123456',
    'ADDRESS': '12 Oak St',
    'CITY': 'Baton Rouge',
    'STATE_CODE': 'LA',
    'DISPLAY_ZIP_CODE': '70808',
    'MAP_LATITUDE': 30.45,
    'MAP_LONGITUDE': -91.15,
    'DATE_ACQUIRED': 1750000000000,
    ...overrides,
  },
};

void main() {
  test('skips malformed HUD records instead of failing the dataset', () async {
    final dio = Dio()
      ..httpClientAdapter = _HudAdapter([
        _record({}),
        // Numbers and strings swapped: still usable, so kept.
        _record({
          'OBJECTID': 2,
          'MAP_LATITUDE': '30.46',
          'CASE_NUM': 221654321,
          'DATE_ACQUIRED': 1750000000000.0,
        }),
        _record({'OBJECTID': 3, 'MAP_LATITUDE': 'not a number'}),
        _record({'OBJECTID': 4, 'ADDRESS': null}),
        'not a feature',
        {'attributes': 'not a map'},
      ]);
    final repo = HudReoPropertyRepository(dio: dio);

    final all = await repo.searchByQuery('');

    expect(all.map((p) => p.id), unorderedEquals(['hud-reo-1', 'hud-reo-2']));
    final second = all.firstWhere((p) => p.id == 'hud-reo-2');
    expect(second.lat, 30.46);
    expect(second.caseNumber, '221654321');
    expect(second.reoDate, isNotNull);
  });
}
