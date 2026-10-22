import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/database_providers.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/features/property/data/mock_property_repository.dart';
import 'package:foretrackp1/features/property/data/property_providers.dart';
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
}
