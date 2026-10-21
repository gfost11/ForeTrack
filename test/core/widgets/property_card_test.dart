import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/core/utils/formatters.dart';
import 'package:foretrackp1/core/widgets/app_icons.dart';
import 'package:foretrackp1/core/widgets/property_card.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';

import '../../helpers/fixtures.dart';

void main() {
  final now = DateTime(2026, 10, 20, 12);

  for (final compact in [false, true]) {
    group(compact ? 'compact card' : 'full card', () {
      testWidgets('shows compact price, stage, equity, address, distance', (
        tester,
      ) async {
        await pumpThemed(
          tester,
          PropertyCard(
            property: buildProperty(
              openingBid: 245000,
              estimatedValue: 350000,
              estimatedEquity: 105000, // 30%
            ),
            distanceMiles: 1.24,
            compact: compact,
            now: now,
            onTap: () {},
          ),
        );

        expect(find.text(r'$245K'), findsOneWidget);
        expect(find.text('opening bid'), findsOneWidget);
        expect(find.text('30% eq.'), findsOneWidget);
        expect(find.text('123 Main St'), findsOneWidget);
        expect(find.text('Baton Rouge, LA 70808'), findsOneWidget);
        expect(find.text('1.2 mi'), findsOneWidget);
        expect(find.text('Auction'), findsOneWidget, reason: 'stage badge');
      });

      testWidgets('invokes onTap', (tester) async {
        var taps = 0;
        await pumpThemed(
          tester,
          PropertyCard(
            property: buildProperty(),
            compact: compact,
            now: now,
            onTap: () => taps++,
          ),
        );
        await tester.tap(find.text('123 Main St'));
        await tester.pumpAndSettle();
        expect(taps, 1);
      });
    });
  }

  testWidgets('flags an auction under 7 days away', (tester) async {
    await pumpThemed(
      tester,
      PropertyCard(
        property: buildProperty(auctionDate: DateTime(2026, 10, 26)),
        now: now,
        onTap: () {},
      ),
    );
    expect(find.text('Auction in 6 days'), findsOneWidget);
  });

  testWidgets('shows "Updated" timestamp and km when chosen', (tester) async {
    await pumpThemed(
      tester,
      PropertyCard(
        property: buildProperty(lastUpdated: DateTime(2026, 10, 20, 10)),
        distanceMiles: 2,
        unit: DistanceUnit.kilometers,
        now: now,
        onTap: () {},
      ),
    );
    expect(find.text('Updated 2h ago'), findsOneWidget);
    expect(find.text('3.2 km'), findsOneWidget);
  });

  testWidgets('land shows "Land" instead of beds/baths', (tester) async {
    await pumpThemed(
      tester,
      PropertyCard(
        property: buildProperty(type: PropertyType.land, beds: 0, baths: 0),
        compact: true,
        now: now,
        onTap: () {},
      ),
    );
    expect(find.text('Land'), findsOneWidget);
    expect(find.textContaining(' bd'), findsNothing);
  });

  testWidgets('save button toggles and is labeled for screen readers', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    var saves = 0;
    var opens = 0;
    await pumpThemed(
      tester,
      PropertyCard(
        property: buildProperty(),
        now: now,
        onTap: () => opens++,
        onToggleSave: () => saves++,
      ),
    );
    expect(find.bySemanticsLabel('Save to watchlist'), findsOneWidget);
    await tester.tap(find.byIcon(AppIcons.save));
    await tester.pumpAndSettle();
    expect(saves, 1);
    expect(opens, 0, reason: 'saving must not also open the property');
    handle.dispose();
  });

  testWidgets('exposes one descriptive semantics label', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpThemed(
      tester,
      PropertyCard(
        property: buildProperty(
          openingBid: 245000,
          auctionDate: DateTime(2026, 10, 26),
        ),
        distanceMiles: 0.5,
        now: now,
        onTap: () {},
      ),
    );
    expect(
      find.bySemanticsLabel(
        RegExp(
          r'^Auction, Opening bid \$245,000, .*123 Main St, Baton Rouge, LA 70808, '
          r'0\.5 mi away, auction in 6 days',
        ),
      ),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('renders in light theme without overflow', (tester) async {
    await pumpThemed(
      tester,
      PropertyCard(
        property: buildProperty(
          street: '9876 Ralph David Abernathy Blvd Unit 420',
        ),
        compact: true,
        distanceMiles: 12.3,
        now: now,
        onTap: () {},
      ),
      theme: AppTheme.light,
    );
    expect(tester.takeException(), isNull);
  });
}
