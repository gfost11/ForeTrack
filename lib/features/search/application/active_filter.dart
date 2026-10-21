import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/property_filter.dart';

part 'active_filter.g.dart';

/// Filters shared by the map scanner and search (the query text lives in
/// search state, not here).
@Riverpod(keepAlive: true)
class ActivePropertyFilter extends _$ActivePropertyFilter {
  @override
  PropertyFilter build() => const PropertyFilter();

  void set(PropertyFilter filter) => state = filter.copyWith(query: '');

  void reset() => state = PropertyFilter(sort: state.sort);
}
