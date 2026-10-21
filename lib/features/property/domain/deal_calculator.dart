import 'property.dart';

/// Inputs for a quick fix-and-flip estimate. All money in whole dollars.
class DealInputs {
  const DealInputs({
    required this.purchasePrice,
    required this.repairEstimate,
    required this.arv,
    this.closingCostPercent = 0,
  });

  /// Sensible starting values for [p]: the stage's headline price, ~10% of
  /// value in repairs (rounded to $1,000), and the estimated value as ARV.
  factory DealInputs.suggestedFor(Property p) => DealInputs(
    purchasePrice: p.headlinePrice,
    repairEstimate: ((p.estimatedValue * 0.10) / 1000).round() * 1000,
    arv: p.estimatedValue,
  );

  final int purchasePrice;
  final int repairEstimate;

  /// After-repair value.
  final int arv;

  /// Optional buy + sell costs as a percent of ARV (0–100).
  final double closingCostPercent;

  DealInputs copyWith({
    int? purchasePrice,
    int? repairEstimate,
    int? arv,
    double? closingCostPercent,
  }) => DealInputs(
    purchasePrice: purchasePrice ?? this.purchasePrice,
    repairEstimate: repairEstimate ?? this.repairEstimate,
    arv: arv ?? this.arv,
    closingCostPercent: closingCostPercent ?? this.closingCostPercent,
  );
}

class DealResult {
  const DealResult({
    required this.totalInvestment,
    required this.closingCosts,
    required this.profit,
    required this.roiPercent,
    required this.maxOffer70,
  });

  /// Purchase + repairs + closing costs.
  final int totalInvestment;
  final int closingCosts;

  /// ARV minus total investment (negative = loss).
  final int profit;

  /// Profit / total investment × 100, or null when nothing is invested.
  final double? roiPercent;

  /// The "70% rule" ceiling: 70% of ARV minus repairs (floored at 0).
  final int maxOffer70;

  bool get isProfitable => profit > 0;
}

abstract final class DealCalculator {
  static DealResult calculate(DealInputs i) {
    final closing = (i.arv * i.closingCostPercent / 100).round();
    final invested = i.purchasePrice + i.repairEstimate + closing;
    final profit = i.arv - invested;
    final maxOffer = (i.arv * 0.7 - i.repairEstimate).round();
    return DealResult(
      totalInvestment: invested,
      closingCosts: closing,
      profit: profit,
      roiPercent: invested > 0 ? profit / invested * 100 : null,
      maxOffer70: maxOffer < 0 ? 0 : maxOffer,
    );
  }
}
