// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Override in tests with `AppDatabase(NativeDatabase.memory())`.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// Override in tests with `AppDatabase(NativeDatabase.memory())`.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// Override in tests with `AppDatabase(NativeDatabase.memory())`.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'59cce38d45eeaba199eddd097d8e149d66f9f3e1';

@ProviderFor(watchlistRepository)
final watchlistRepositoryProvider = WatchlistRepositoryProvider._();

final class WatchlistRepositoryProvider
    extends
        $FunctionalProvider<
          WatchlistRepository,
          WatchlistRepository,
          WatchlistRepository
        >
    with $Provider<WatchlistRepository> {
  WatchlistRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchlistRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchlistRepositoryHash();

  @$internal
  @override
  $ProviderElement<WatchlistRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchlistRepository create(Ref ref) {
    return watchlistRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchlistRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchlistRepository>(value),
    );
  }
}

String _$watchlistRepositoryHash() =>
    r'8dd371d2e48cd6e5a73455b8ee0678b033e4c92f';

@ProviderFor(savedSearchRepository)
final savedSearchRepositoryProvider = SavedSearchRepositoryProvider._();

final class SavedSearchRepositoryProvider
    extends
        $FunctionalProvider<
          SavedSearchRepository,
          SavedSearchRepository,
          SavedSearchRepository
        >
    with $Provider<SavedSearchRepository> {
  SavedSearchRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedSearchRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedSearchRepositoryHash();

  @$internal
  @override
  $ProviderElement<SavedSearchRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SavedSearchRepository create(Ref ref) {
    return savedSearchRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SavedSearchRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SavedSearchRepository>(value),
    );
  }
}

String _$savedSearchRepositoryHash() =>
    r'a22425921b45919f64d1dd6fdc810538e8d56d45';

@ProviderFor(watchlistEntries)
final watchlistEntriesProvider = WatchlistEntriesProvider._();

final class WatchlistEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WatchlistEntry>>,
          List<WatchlistEntry>,
          Stream<List<WatchlistEntry>>
        >
    with
        $FutureModifier<List<WatchlistEntry>>,
        $StreamProvider<List<WatchlistEntry>> {
  WatchlistEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchlistEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchlistEntriesHash();

  @$internal
  @override
  $StreamProviderElement<List<WatchlistEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<WatchlistEntry>> create(Ref ref) {
    return watchlistEntries(ref);
  }
}

String _$watchlistEntriesHash() => r'a7ad1ac7337d6fdd87c97e83f9bbe181ef3d8042';

@ProviderFor(isSaved)
final isSavedProvider = IsSavedFamily._();

final class IsSavedProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  IsSavedProvider._({
    required IsSavedFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'isSavedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$isSavedHash();

  @override
  String toString() {
    return r'isSavedProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    final argument = this.argument as String;
    return isSaved(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is IsSavedProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$isSavedHash() => r'8a4b39f49cb2dd77e32e67826332d871fcf389d2';

final class IsSavedFamily extends $Family
    with $FunctionalFamilyOverride<Stream<bool>, String> {
  IsSavedFamily._()
    : super(
        retry: null,
        name: r'isSavedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  IsSavedProvider call(String propertyId) =>
      IsSavedProvider._(argument: propertyId, from: this);

  @override
  String toString() => r'isSavedProvider';
}

@ProviderFor(propertyNotes)
final propertyNotesProvider = PropertyNotesFamily._();

final class PropertyNotesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PropertyNote>>,
          List<PropertyNote>,
          Stream<List<PropertyNote>>
        >
    with
        $FutureModifier<List<PropertyNote>>,
        $StreamProvider<List<PropertyNote>> {
  PropertyNotesProvider._({
    required PropertyNotesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'propertyNotesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$propertyNotesHash();

  @override
  String toString() {
    return r'propertyNotesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<PropertyNote>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PropertyNote>> create(Ref ref) {
    final argument = this.argument as String;
    return propertyNotes(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PropertyNotesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$propertyNotesHash() => r'f3b72e16cf457bc1048025c3fec0c01018d16dca';

final class PropertyNotesFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<PropertyNote>>, String> {
  PropertyNotesFamily._()
    : super(
        retry: null,
        name: r'propertyNotesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PropertyNotesProvider call(String propertyId) =>
      PropertyNotesProvider._(argument: propertyId, from: this);

  @override
  String toString() => r'propertyNotesProvider';
}

@ProviderFor(savedSearches)
final savedSearchesProvider = SavedSearchesProvider._();

final class SavedSearchesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SavedSearch>>,
          List<SavedSearch>,
          Stream<List<SavedSearch>>
        >
    with
        $FutureModifier<List<SavedSearch>>,
        $StreamProvider<List<SavedSearch>> {
  SavedSearchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedSearchesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedSearchesHash();

  @$internal
  @override
  $StreamProviderElement<List<SavedSearch>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SavedSearch>> create(Ref ref) {
    return savedSearches(ref);
  }
}

String _$savedSearchesHash() => r'0366f7521b87eec16b7a32994a9c72a781c2dd65';
