import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:foretrackp1/features/search/domain/property_filter.dart';
import 'package:foretrackp1/features/search/presentation/filter_sheet.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fixtures.dart';

void main() {
  final now = DateTime(2026, 10, 20);

  Future<void> pumpSheet(
    WidgetTester tester, {
    PropertyFilter initial = const PropertyFilter(),
    required ValueChanged<PropertyFilter> onApply,
  }) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await pumpThemed(
      tester,
      FilterSheet(initial: initial, onApply: onApply, now: now),
    );
  }

  // The sheet body is a lazy ListView: scroll until built, then fully reveal.
  Future<void> scrollTo(WidgetTester tester, Finder f) async {
    await tester.scrollUntilVisible(
      f,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(f);
    await tester.pumpAndSettle();
  }

  testWidgets('applying with no changes returns the initial filter', (
    tester,
  ) async {
    PropertyFilter? applied;
    await pumpSheet(tester, onApply: (f) => applied = f);

    expect(find.text('Show all properties'), findsOneWidget);
    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied, const PropertyFilter());
  });

  testWidgets('selecting stages updates the filter and apply label', (
    tester,
  ) async {
    PropertyFilter? applied;
    await pumpSheet(tester, onApply: (f) => applied = f);

    await tester.tap(find.byKey(const Key('stage-auction')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('stage-bankOwned')));
    await tester.pump();
    expect(find.text('Apply 2 filters'), findsOneWidget);

    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied!.stages, {PropertyStage.auction, PropertyStage.bankOwned});
  });

  testWidgets('tapping a selected stage removes it', (tester) async {
    PropertyFilter? applied;
    await pumpSheet(
      tester,
      initial: const PropertyFilter(stages: {PropertyStage.auction}),
      onApply: (f) => applied = f,
    );
    await tester.tap(find.byKey(const Key('stage-auction')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied!.stages, isEmpty);
  });

  testWidgets('beds segmented control sets a minimum', (tester) async {
    PropertyFilter? applied;
    await pumpSheet(tester, onApply: (f) => applied = f);

    await scrollTo(tester, find.text('3+').first);
    await tester.tap(find.text('3+').first);
    await tester.pump();
    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied!.minBeds, 3);
  });

  testWidgets('auction preset sets a date range from today', (tester) async {
    PropertyFilter? applied;
    await pumpSheet(tester, onApply: (f) => applied = f);

    await scrollTo(tester, find.text('Next 7 days'));
    await tester.tap(find.text('Next 7 days'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied!.auctionFrom, DateTime(2026, 10, 20));
    expect(applied!.auctionTo, DateTime(2026, 10, 27));
  });

  testWidgets('sort choice is applied', (tester) async {
    PropertyFilter? applied;
    await pumpSheet(tester, onApply: (f) => applied = f);

    await scrollTo(tester, find.text(SortOption.highestEquity.label));
    await tester.tap(find.text(SortOption.highestEquity.label));
    await tester.pump();
    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied!.sort, SortOption.highestEquity);
  });

  testWidgets('reset clears criteria but keeps the sort', (tester) async {
    PropertyFilter? applied;
    await pumpSheet(
      tester,
      initial: const PropertyFilter(
        stages: {PropertyStage.auction},
        minBeds: 2,
        minEquityPercent: 30,
        sort: SortOption.lowestPrice,
      ),
      onApply: (f) => applied = f,
    );
    expect(find.text('Apply 3 filters'), findsOneWidget);

    await tester.tap(find.byKey(const Key('filter-reset')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('filter-apply')));
    expect(applied, const PropertyFilter(sort: SortOption.lowestPrice));
  });
}
