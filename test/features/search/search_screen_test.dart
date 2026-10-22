import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/database_providers.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/core/widgets/app_chips.dart';
import 'package:foretrackp1/core/widgets/property_card.dart';
import 'package:foretrackp1/features/property/data/mock_property_repository.dart';
import 'package:foretrackp1/features/property/data/property_providers.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/search/application/active_filter.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';
import 'package:foretrackp1/features/search/presentation/search_screen.dart';
import 'package:foretrackp1/features/settings/application/settings_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fixtures.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpSearch(WidgetTester tester, {bool offline = false}) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final preferences = await SharedPreferences.getInstance();
    final dataset = await tester.runAsync(loadDatasetJson);
    final repository = MockPropertyRepository(
      loadJson: () async => dataset!,
      latency: Duration.zero,
      clock: () => datasetNow,
      isOffline: () => offline,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSavedProvider.overrideWith(
            (ref, propertyId) => const Stream<bool>.empty(),
          ),
          propertyRepositoryProvider.overrideWithValue(repository),
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: MaterialApp(theme: AppTheme.dark, home: const SearchScreen()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('searching Atlanta only displays Atlanta property cards', (
    tester,
  ) async {
    await pumpSearch(tester);
    await tester.enterText(find.byType(TextField).first, 'atlanta');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    final visible = tester.widgetList<PropertyCard>(find.byType(PropertyCard));
    expect(visible, isNotEmpty);
    expect(
      visible.every((card) => card.property.address.city == 'Atlanta'),
      isTrue,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets('removing a filter chip changes the result count', (
    tester,
  ) async {
    await pumpSearch(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(SearchScreen)),
    );
    container
        .read(activePropertyFilterProvider.notifier)
        .set(const PropertyFilter(stages: {PropertyStage.auction}));
    await tester.pumpAndSettle();
    final filtered = container.read(activePropertyFilterProvider);
    expect(filtered.activeCount, 1);
    final before = tester.widget<Text>(find.textContaining('results ·')).data;

    await tester.tap(find.byType(RemovableChip).first);
    await tester.pumpAndSettle();
    expect(container.read(activePropertyFilterProvider).activeCount, 0);
    final after = tester.widget<Text>(find.textContaining('results ·')).data;
    expect(after, isNot(before));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets('offline repository shows offline state', (tester) async {
    await pumpSearch(tester, offline: true);
    expect(find.text("You're offline"), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
