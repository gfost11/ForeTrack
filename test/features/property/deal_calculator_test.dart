import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/features/property/domain/deal_calculator.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('profit and ROI from purchase, repairs and ARV', () {
    final r = DealCalculator.calculate(
      const DealInputs(
        purchasePrice: 150000,
        repairEstimate: 30000,
        arv: 240000,
      ),
    );
    expect(r.totalInvestment, 180000);
    expect(r.profit, 60000);
    expect(r.roiPercent, closeTo(33.33, 0.01));
    expect(r.isProfitable, isTrue);
  });

  test('a losing deal has negative profit and ROI', () {
    final r = DealCalculator.calculate(
      const DealInputs(
        purchasePrice: 200000,
        repairEstimate: 40000,
        arv: 220000,
      ),
    );
    expect(r.profit, -20000);
    expect(r.roiPercent, closeTo(-8.33, 0.01));
    expect(r.isProfitable, isFalse);
  });

  test('closing costs are a percent of ARV', () {
    final r = DealCalculator.calculate(
      const DealInputs(
        purchasePrice: 100000,
        repairEstimate: 20000,
        arv: 200000,
        closingCostPercent: 8,
      ),
    );
    expect(r.closingCosts, 16000);
    expect(r.totalInvestment, 136000);
    expect(r.profit, 64000);
  });

  test('ROI is null when nothing is invested', () {
    final r = DealCalculator.calculate(
      const DealInputs(purchasePrice: 0, repairEstimate: 0, arv: 100000),
    );
    expect(r.roiPercent, isNull);
  });

  test('70% rule max offer, floored at zero', () {
    expect(
      DealCalculator.calculate(
        const DealInputs(purchasePrice: 1, repairEstimate: 30000, arv: 200000),
      ).maxOffer70,
      110000,
    );
    expect(
      DealCalculator.calculate(
        const DealInputs(purchasePrice: 1, repairEstimate: 90000, arv: 100000),
      ).maxOffer70,
      0,
    );
  });

  test('suggested inputs use the stage headline price and est. value', () {
    final auction = buildProperty(openingBid: 180000, estimatedValue: 301000);
    final i = DealInputs.suggestedFor(auction);
    expect(i.purchasePrice, 180000);
    expect(i.arv, 301000);
    expect(i.repairEstimate, 30000);

    final reo = buildProperty(
      stage: PropertyStage.bankOwned,
      openingBid: null,
      listPrice: 210000,
    );
    expect(DealInputs.suggestedFor(reo).purchasePrice, 210000);
  });
}
