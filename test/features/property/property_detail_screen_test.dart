import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/database_providers.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/features/property/data/property_providers.dart';
import 'package:foretrackp1/features/property/domain/property.dart';
import 'package:foretrackp1/features/property/presentation/property_detail_screen.dart';
import 'package:foretrackp1/features/watchlist/domain/watchlist_entry.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fixtures.dart';

void main() {
  Future<void> pumpDetail(WidgetTester tester, Property? property) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          propertyDetailProvider('p1').overrideWith((ref) async => property),
          isSavedProvider.overrideWith((ref, id) => const Stream<bool>.empty()),
          propertyNotesProvider.overrideWith(
            (ref, id) => Stream.value(const <PropertyNote>[]),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const PropertyDetailScreen(propertyId: 'p1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows price, stage, key dates, facts, and calculator', (
    tester,
  ) async {
    await pumpDetail(
      tester,
      buildProperty(auctionDate: DateTime(2026, 10, 29)),
    );
    expect(find.text('123 Main St'), findsOneWidget);
    expect(find.text(r'$200,000'), findsWidgets);
    expect(find.text('Key dates'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Property facts'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Property facts'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Quick deal calculator'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Quick deal calculator'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets('shows not-found state for missing property', (tester) async {
    await pumpDetail(tester, null);
    expect(find.text('This property is no longer available'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
