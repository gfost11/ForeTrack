import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/geo.dart';
import 'property_filter.dart';

part 'saved_search.freezed.dart';

/// A saved filter + area combination that can raise alerts.
@freezed
abstract class SavedSearch with _$SavedSearch {
  const SavedSearch._();

  const factory SavedSearch({
    required int id,
    required String name,

    /// Full filter, including the free-text query (city, ZIP, county...).
    required PropertyFilter filter,

    /// Optional circular map area (set together with [radiusMiles]).
    GeoPoint? center,
    double? radiusMiles,
    @Default(true) bool alertsEnabled,
    required DateTime createdAt,
    DateTime? lastCheckedAt,

    /// Ids that matched at the last check; anything new raises an alert.
    @Default(<String>[]) List<String> knownIds,

    /// New matches since the user last opened this search.
    @Default(0) int unseenCount,
  }) = _SavedSearch;

  bool get hasArea => center != null && radiusMiles != null;
}
