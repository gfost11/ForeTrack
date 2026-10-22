import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../settings/application/settings_controller.dart';
import '../domain/property.dart';
import 'api_property_repository.dart';
import 'mock_property_repository.dart';
import 'property_repository.dart';

part 'property_providers.g.dart';

const mockDataAsset = 'assets/data/properties.json';

/// Composition root for the data layer. To use a real provider, return e.g.
/// `ApiPropertyRepository.withBaseUrl(...)` here — the UI is unaffected.
@Riverpod(keepAlive: true)
PropertyRepository propertyRepository(Ref ref) {
  const apiUrl = String.fromEnvironment('FORETRACK_API_URL');
  if (apiUrl.isNotEmpty) {
    return ApiPropertyRepository.withBaseUrl(apiUrl);
  }
  return MockPropertyRepository(
    loadJson: () => rootBundle.loadString(mockDataAsset),
    isOffline: () => ref.read(settingsProvider).simulateOffline,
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
