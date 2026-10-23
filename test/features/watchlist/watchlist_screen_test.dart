import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/database_providers.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/features/property/data/mock_property_repository.dart';
import 'package:foretrackp1/features/property/data/property_providers.dart';
import 'package:foretrackp1/features/property/domain/property.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/watchlist/application/watchlist_controller.dart';
import 'package:foretrackp1/features/watchlist/domain/watchlist_entry.dart';
import 'package:foretrackp1/features/watchlist/presentation/watchlist_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fixtures.dart';

void main() {
  testWidgets('saved property shows stage change and tag filter', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final property = buildProperty(
      stage: PropertyStage.bankOwned,
      listPrice: 230000,
    );
    final entry = WatchlistEntry(
      propertyId: property.id,
      savedAt: DateTime(2026, 10, 20),
      snapshotStage: PropertyStage.auction,
      snapshotPrice: property.headlinePrice,
      tags: const ['Drive by'],
    );
    final repository = MockPropertyRepository(
      loadJson: () async => jsonEncode({
        'generatedAt': datasetNow.toIso8601String(),
        'properties': [property.toJson()],
      }),
      latency: Duration.zero,
      clock: () => datasetNow,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          propertyRepositoryProvider.overrideWithValue(repository),
          watchlistEntriesProvider.overrideWith((ref) => Stream.value([entry])),
          savedSearchesProvider.overrideWith((ref) => const Stream.empty()),
          latestWatchlistNotesProvider.overrideWith(
            (ref) => Stream.value(const <String, PropertyNote>{}),
          ),
        ],
        child: MaterialApp(theme: AppTheme.dark, home: const WatchlistScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Now bank-owned'), findsOneWidget);
    expect(find.text('Drive by'), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets(
    'a just-saved property is not flagged unavailable while loading',
    (tester) async {
      tester.view.physicalSize = const Size(1170, 2532);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final first = buildProperty(id: 'a', street: '1 First St');
      final second = buildProperty(id: 'b', street: '2 Second St');
      WatchlistEntry entry(String id) => WatchlistEntry(
        propertyId: id,
        savedAt: DateTime(2026, 10, 20),
        snapshotStage: PropertyStage.auction,
        snapshotPrice: first.headlinePrice,
      );
      final repository = _GatedRepository(
        loadJson: () async => jsonEncode({
          'generatedAt': datasetNow.toIso8601String(),
          'properties': [first.toJson(), second.toJson()],
        }),
      );
      final entries = StreamController<List<WatchlistEntry>>();
      addTearDown(entries.close);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            propertyRepositoryProvider.overrideWithValue(repository),
            watchlistEntriesProvider.overrideWith((ref) => entries.stream),
            savedSearchesProvider.overrideWith((ref) => const Stream.empty()),
            latestWatchlistNotesProvider.overrideWith(
              (ref) => Stream.value(const <String, PropertyNote>{}),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.dark,
            home: const WatchlistScreen(),
          ),
        ),
      );
      entries.add([entry('a')]);
      await tester.pumpAndSettle();
      expect(find.text('1 First St'), findsOneWidget);

      // Save 'b'; its details are still loading.
      repository.gate = Completer();
      entries.add([entry('a'), entry('b')]);
      await tester.pump();
      await tester.pump();
      expect(find.textContaining('unavailable'), findsNothing);
      expect(find.text('Saved (2)'), findsOneWidget);

      repository.gate!.complete();
      await tester.pumpAndSettle();
      expect(find.text('2 Second St'), findsOneWidget);
      expect(find.textContaining('unavailable'), findsNothing);

      // An id the source genuinely lacks is still reported.
      entries.add([entry('a'), entry('b'), entry('gone')]);
      await tester.pumpAndSettle();
      expect(
        find.text('1 saved property is unavailable in this data source'),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    },
  );
}

class _GatedRepository extends MockPropertyRepository {
  _GatedRepository({required super.loadJson})
    : super(latency: Duration.zero, clock: () => datasetNow);

  Completer<void>? gate;

  @override
  Future<List<Property>> getByIds(Iterable<String> ids) async {
    await gate?.future;
    return super.getByIds(ids);
  }
}
