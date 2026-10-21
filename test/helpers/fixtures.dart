import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/features/property/domain/property.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';
import 'package:material_ui/material_ui.dart';

/// The mock dataset's `generatedAt`. Using it as "now" means no date shift.
final datasetNow = DateTime.utc(2026, 10, 20, 12);

Future<String> loadDatasetJson() =>
    File('assets/data/properties.json').readAsString();

Property buildProperty({
  String id = 'p1',
  PropertyStage stage = PropertyStage.auction,
  int estimatedValue = 300000,
  int? openingBid = 200000,
  int? listPrice,
  int? estimatedEquity = 100000,
  int beds = 3,
  double baths = 2,
  int? sqft = 1650,
  PropertyType type = PropertyType.singleFamily,
  String street = '123 Main St',
  String city = 'Baton Rouge',
  String state = 'LA',
  String zip = '70808',
  String county = 'East Baton Rouge Parish',
  double lat = 30.41,
  double lng = -91.14,
  DateTime? auctionDate,
  DateTime? lastUpdated,
  DateTime? addedAt,
}) {
  final added = addedAt ?? DateTime.utc(2026, 9, 1);
  return Property(
    id: id,
    address: Address(
      street: street,
      city: city,
      state: state,
      zip: zip,
      county: county,
    ),
    lat: lat,
    lng: lng,
    stage: stage,
    estimatedValue: estimatedValue,
    openingBid: openingBid,
    listPrice: listPrice,
    estimatedEquity: estimatedEquity,
    beds: beds,
    baths: baths,
    sqft: sqft,
    propertyType: type,
    auctionDate: auctionDate,
    lastUpdated: lastUpdated ?? DateTime.utc(2026, 10, 19),
    statusHistory: [StatusEvent(date: added, stage: stage, title: 'Filed')],
  );
}

/// Pumps [child] inside the app's dark theme.
Future<void> pumpThemed(
  WidgetTester tester,
  Widget child, {
  ThemeData? theme,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.dark,
      home: Scaffold(body: child),
    ),
  );
}
