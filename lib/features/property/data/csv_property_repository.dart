import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../core/errors.dart';
import '../domain/property.dart';
import 'county_csv.dart';
import 'in_memory_property_repository.dart';

/// Serves a county foreclosure CSV export (see [CountyCsv] for the columns).
///
/// The CSV can be bundled as an asset or hosted at a URL. A hosted file is
/// fetched again every [reloadEvery]; rows that are new or changed since the
/// previous fetch get `lastUpdated = now`, so saved-search and watchlist
/// alerts pick them up even when the file has no `last_updated` column.
class CsvPropertyRepository extends InMemoryPropertyRepository {
  CsvPropertyRepository({
    required this._loadCsv,
    super.reloadEvery,
    super.isOffline,
    super.clock,
  });

  /// Downloads the CSV from [url] on each reload.
  factory CsvPropertyRepository.url(
    String url, {
    Duration reloadEvery = const Duration(minutes: 15),
    bool Function()? isOffline,
    Dio? dio,
  }) {
    final client =
        dio ??
        Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 30),
            responseType: ResponseType.plain,
          ),
        );
    return CsvPropertyRepository(
      loadCsv: () async {
        try {
          final res = await client.get<String>(url);
          return res.data ?? '';
        } on DioException catch (e) {
          throw switch (e.type) {
            DioExceptionType.connectionError ||
            DioExceptionType.connectionTimeout ||
            DioExceptionType.receiveTimeout => const OfflineException(),
            _ => AppException(
              'Couldn\'t load property data (${e.response?.statusCode ?? e.type.name}).',
            ),
          };
        }
      },
      reloadEvery: reloadEvery,
      isOffline: isOffline,
    );
  }

  final Future<String> Function() _loadCsv;

  /// Rows the last fetch could not import, for diagnostics.
  List<SkippedRow> skipped = const [];

  @override
  Future<Iterable<Property>> fetchAll() async {
    final now = clock();
    final result = CountyCsv.parse(await _loadCsv(), now: now);
    skipped = result.skipped;
    if (skipped.isNotEmpty) {
      debugPrint(
        'CSV import skipped ${skipped.length} rows: ${skipped.take(5).join('; ')}',
      );
    }
    // Nothing importable (an HTML error page served with 200, or a body that
    // went empty) is a failed load, not an empty county: replacing the data
    // would reset every saved search and later re-alert on every row.
    if (result.properties.isEmpty && (skipped.isNotEmpty || byId.isNotEmpty)) {
      throw const AppException('The property file had no importable rows.');
    }
    if (byId.isEmpty) return result.properties;

    return [
      for (final p in result.properties)
        switch (byId[p.id]) {
          final prev? when p.copyWith(lastUpdated: prev.lastUpdated) == prev =>
            prev,
          _ => p.copyWith(lastUpdated: now),
        },
    ];
  }
}
