import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../property/data/property_providers.dart';
import '../../property/domain/property.dart';
import '../../settings/application/settings_controller.dart';
import 'active_filter.dart';

part 'search_controller.g.dart';

/// Search text is independent of the filters shared with Scan.
@Riverpod(keepAlive: true)
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void set(String value) => state = value.trim();
}

@riverpod
Future<List<Property>> searchResults(Ref ref) {
  final query = ref.watch(searchQueryProvider);
  final filter = ref.watch(activePropertyFilterProvider);
  ref.watch(dataRevisionProvider);
  // The mock repository reads this setting when queried.
  ref.watch(settingsProvider);
  return ref
      .watch(propertyRepositoryProvider)
      .searchByQuery(query, filter: filter);
}
