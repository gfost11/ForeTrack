import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../settings/application/settings_controller.dart';
import '../domain/property.dart';
import 'api_property_repository.dart';
import 'csv_property_repository.dart';
import 'hud_reo_property_repository.dart';
import 'mock_property_repository.dart';
import 'property_repository.dart';

part 'property_providers.g.dart';

const mockDataAsset = 'assets/data/properties.json';
const hudDataMode = String.fromEnvironment('FORETRACK_DATA_SOURCE') == 'hud';

/// County CSV hosted at a URL, fetched again every 15 minutes:
/// `--dart-define=FORETRACK_CSV_URL=https://...`.
const csvDataUrl = String.fromEnvironment('FORETRACK_CSV_URL');

/// County CSV bundled under `assets/data/`:
/// `--dart-define=FORETRACK_CSV_ASSET=assets/data/sample_county.csv`.
const csvDataAsset = String.fromEnvironment('FORETRACK_CSV_ASSET');

/// Composition root for the data layer, first match wins: the HUD REO feed
/// (`FORETRACK_DATA_SOURCE=hud`), the HTTP API (`FORETRACK_API_URL`, e.g. the
/// local `tool/serve.dart` server), a county CSV, or the bundled synthetic
/// sample data. The UI is unaffected.
@Riverpod(keepAlive: true)
PropertyRepository propertyRepository(Ref ref) {
  if (hudDataMode) return HudReoPropertyRepository();
  bool isOffline() => ref.read(settingsProvider).simulateOffline;
  const apiUrl = String.fromEnvironment('FORETRACK_API_URL');
  if (apiUrl.isNotEmpty) {
    return ApiPropertyRepository.withBaseUrl(apiUrl);
  }
  if (csvDataUrl.isNotEmpty) {
    return CsvPropertyRepository.url(csvDataUrl, isOffline: isOffline);
  }
  if (csvDataAsset.isNotEmpty) {
    return CsvPropertyRepository(
      loadCsv: () => rootBundle.loadString(csvDataAsset),
      isOffline: isOffline,
    );
  }
  return MockPropertyRepository(
    loadJson: () => rootBundle.loadString(mockDataAsset),
    isOffline: isOffline,
  );
}

/// Bumped whenever underlying data changes (background refresh), so detail
/// and watchlist views refetch.
@Riverpod(keepAlive: true)
class DataRevision extends _$DataRevision {
  @override
  int build() => 0;

  void bump() => state++;
}

@riverpod
Future<Property?> propertyDetail(Ref ref, String id) {
  ref.watch(dataRevisionProvider);
  return ref.watch(propertyRepositoryProvider).getById(id);
}
