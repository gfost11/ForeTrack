// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composition root for the data layer, first match wins: the HUD REO feed
/// (`FORETRACK_DATA_SOURCE=hud`), the HTTP API (`FORETRACK_API_URL`, e.g. the
/// local `tool/serve.dart` server), a county CSV, or the bundled synthetic
/// sample data. The UI is unaffected.

@ProviderFor(propertyRepository)
final propertyRepositoryProvider = PropertyRepositoryProvider._();

/// Composition root for the data layer, first match wins: the HUD REO feed
/// (`FORETRACK_DATA_SOURCE=hud`), the HTTP API (`FORETRACK_API_URL`, e.g. the
/// local `tool/serve.dart` server), a county CSV, or the bundled synthetic
/// sample data. The UI is unaffected.

final class PropertyRepositoryProvider
    extends
        $FunctionalProvider<
          PropertyRepository,
          PropertyRepository,
          PropertyRepository
        >
    with $Provider<PropertyRepository> {
  /// Composition root for the data layer, first match wins: the HUD REO feed
  /// (`FORETRACK_DATA_SOURCE=hud`), the HTTP API (`FORETRACK_API_URL`, e.g. the
  /// local `tool/serve.dart` server), a county CSV, or the bundled synthetic
  /// sample data. The UI is unaffected.
  PropertyRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'propertyRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$propertyRepositoryHash();

  @$internal
  @override
  $ProviderElement<PropertyRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PropertyRepository create(Ref ref) {
    return propertyRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PropertyRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PropertyRepository>(value),
    );
  }
}

String _$propertyRepositoryHash() =>
    r'29f70bb3597e9e8cdb106687949272b6916b7e4b';

/// Bumped whenever underlying data changes (background refresh), so detail
/// and watchlist views refetch.

@ProviderFor(DataRevision)
final dataRevisionProvider = DataRevisionProvider._();

/// Bumped whenever underlying data changes (background refresh), so detail
/// and watchlist views refetch.
final class DataRevisionProvider extends $NotifierProvider<DataRevision, int> {
  /// Bumped whenever underlying data changes (background refresh), so detail
  /// and watchlist views refetch.
  DataRevisionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataRevisionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataRevisionHash();

  @$internal
  @override
  DataRevision create() => DataRevision();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$dataRevisionHash() => r'ca037e5b229ceeefae691f4c00320644b0d8410e';

/// Bumped whenever underlying data changes (background refresh), so detail
/// and watchlist views refetch.

abstract class _$DataRevision extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(propertyDetail)
final propertyDetailProvider = PropertyDetailFamily._();

final class PropertyDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<Property?>,
          Property?,
          FutureOr<Property?>
        >
    with $FutureModifier<Property?>, $FutureProvider<Property?> {
  PropertyDetailProvider._({
    required PropertyDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'propertyDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertyDetailHash();

  @override
  String toString() {
    return r'propertyDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Property?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Property?> create(Ref ref) {
    final argument = this.argument as String;
    return propertyDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PropertyDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertyDetailHash() => r'9f82c8a3668ccebdc7f2c23f97064e66be1f88fd';

final class PropertyDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Property?>, String> {
  PropertyDetailFamily._()
    : super(
        retry: null,
        name: r'propertyDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PropertyDetailProvider call(String id) =>
      PropertyDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'propertyDetailProvider';
}
