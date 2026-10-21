import 'package:json_annotation/json_annotation.dart';

enum PropertyStage {
  @JsonValue('pre_foreclosure')
  preForeclosure('Pre-foreclosure', 'Pre-FC'),
  @JsonValue('auction')
  auction('Auction', 'Auction'),
  @JsonValue('bank_owned')
  bankOwned('Bank-owned (REO)', 'REO'),
  @JsonValue('sold_removed')
  soldRemoved('Sold / Removed', 'Sold');

  const PropertyStage(this.label, this.shortLabel);

  final String label;
  final String shortLabel;

  /// Stages a user can actively pursue (shown in filters by default).
  static const active = [preForeclosure, auction, bankOwned];
}

enum PropertyType {
  @JsonValue('single_family')
  singleFamily('Single-family'),
  @JsonValue('condo')
  condo('Condo'),
  @JsonValue('townhouse')
  townhouse('Townhouse'),
  @JsonValue('multi_family')
  multiFamily('Multi-family'),
  @JsonValue('land')
  land('Land');

  const PropertyType(this.label);

  final String label;
}
