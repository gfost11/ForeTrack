// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watchlist_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(watchlistSnapshot)
final watchlistSnapshotProvider = WatchlistSnapshotProvider._();

final class WatchlistSnapshotProvider
    extends
        $FunctionalProvider<
          AsyncValue<WatchlistSnapshot>,
          WatchlistSnapshot,
          FutureOr<WatchlistSnapshot>
        >
    with
        $FutureModifier<WatchlistSnapshot>,
        $FutureProvider<WatchlistSnapshot> {
  WatchlistSnapshotProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchlistSnapshotProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchlistSnapshotHash();

  @$internal
  @override
  $FutureProviderElement<WatchlistSnapshot> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<WatchlistSnapshot> create(Ref ref) {
    return watchlistSnapshot(ref);
  }
}

String _$watchlistSnapshotHash() => r'ed94027657f07f7740265fb0b29558e735da2a1a';

@ProviderFor(watchlistItems)
final watchlistItemsProvider = WatchlistItemsProvider._();

final class WatchlistItemsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TrackedProperty>>,
          List<TrackedProperty>,
          FutureOr<List<TrackedProperty>>
        >
    with
        $FutureModifier<List<TrackedProperty>>,
        $FutureProvider<List<TrackedProperty>> {
  WatchlistItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchlistItemsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchlistItemsHash();

  @$internal
  @override
  $FutureProviderElement<List<TrackedProperty>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TrackedProperty>> create(Ref ref) {
    return watchlistItems(ref);
  }
}

String _$watchlistItemsHash() => r'53c307928eb89102dd8ef4cdf2374c90254d6b9b';

@ProviderFor(unseenWatchlistCount)
final unseenWatchlistCountProvider = UnseenWatchlistCountProvider._();

final class UnseenWatchlistCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  UnseenWatchlistCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unseenWatchlistCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unseenWatchlistCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return unseenWatchlistCount(ref);
  }
}

String _$unseenWatchlistCountHash() =>
    r'cddb317dcf8cd1b36cfd365814f9fe2962d123f4';

@ProviderFor(latestWatchlistNotes)
final latestWatchlistNotesProvider = LatestWatchlistNotesProvider._();

final class LatestWatchlistNotesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, PropertyNote>>,
          Map<String, PropertyNote>,
          Stream<Map<String, PropertyNote>>
        >
    with
        $FutureModifier<Map<String, PropertyNote>>,
        $StreamProvider<Map<String, PropertyNote>> {
  LatestWatchlistNotesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'latestWatchlistNotesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$latestWatchlistNotesHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, PropertyNote>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, PropertyNote>> create(Ref ref) {
    return latestWatchlistNotes(ref);
  }
}

String _$latestWatchlistNotesHash() =>
    r'bbc534b52081e3a9758f362801bd6942a3632030';
