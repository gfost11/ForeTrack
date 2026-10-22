import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/features/property/presentation/widgets/deal_calculator_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fixtures.dart';

void main() {
  testWidgets(
    'prefills values and updates profit when purchase price changes',
    (tester) async {
      await pumpThemed(tester, DealCalculatorCard(property: buildProperty()));
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('deal-input-0')))
            .controller!
            .text,
        '200,000',
      );
      expect(find.text(r'$70,000'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('deal-input-0')), '350000');
      await tester.pump();
      expect(find.text(r'-$80,000'), findsOneWidget);
    },
  );

  testWidgets('zero inputs do not crash and show unavailable ROI', (
    tester,
  ) async {
    await pumpThemed(tester, DealCalculatorCard(property: buildProperty()));
    for (var i = 0; i < 3; i++) {
      await tester.enterText(find.byKey(Key('deal-input-$i')), '');
    }
    await tester.pump();
    expect(find.text('—'), findsOneWidget);
    expect(find.text(r'$0'), findsWidgets);
  });
}
