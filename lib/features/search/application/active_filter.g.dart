// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_filter.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Filters shared by the map scanner and search (the query text lives in
/// search state, not here).

@ProviderFor(ActivePropertyFilter)
final activePropertyFilterProvider = ActivePropertyFilterProvider._();

/// Filters shared by the map scanner and search (the query text lives in
/// search state, not here).
final class ActivePropertyFilterProvider
    extends $NotifierProvider<ActivePropertyFilter, PropertyFilter> {
  /// Filters shared by the map scanner and search (the query text lives in
  /// search state, not here).
  ActivePropertyFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activePropertyFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activePropertyFilterHash();

  @$internal
  @override
  ActivePropertyFilter create() => ActivePropertyFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PropertyFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PropertyFilter>(value),
    );
  }
}

String _$activePropertyFilterHash() =>
    r'c8d6346955d0486372bdacc3e38a96c23e126876';

/// Filters shared by the map scanner and search (the query text lives in
/// search state, not here).

abstract class _$ActivePropertyFilter extends $Notifier<PropertyFilter> {
  PropertyFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PropertyFilter, PropertyFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PropertyFilter, PropertyFilter>,
              PropertyFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
