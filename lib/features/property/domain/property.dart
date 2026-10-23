import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/geo.dart';
import 'property_stage.dart';

part 'property.freezed.dart';
part 'property.g.dart';

@freezed
abstract class Address with _$Address {
  const Address._();

  const factory Address({
    required String street,
    required String city,
    required String state,
    required String zip,
    required String county,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  /// `Baton Rouge, LA 70808`
  String get cityLine => '$city, $state $zip';

  /// `123 Main St, Baton Rouge, LA 70808`
  String get oneLine => '$street, $cityLine';
}

/// One milestone in a property's foreclosure history.
@freezed
abstract class StatusEvent with _$StatusEvent {
  const factory StatusEvent({
    required DateTime date,
    required PropertyStage stage,
    required String title,
  }) = _StatusEvent;

  factory StatusEvent.fromJson(Map<String, dynamic> json) =>
      _$StatusEventFromJson(json);
}

@freezed
abstract class Property with _$Property {
  const Property._();

  const factory Property({
    required String id,
    required Address address,
    required double lat,
    required double lng,
    required PropertyStage stage,
    required int estimatedValue,

    /// False when the source does not publish a price or valuation.
    @Default(true) bool priceAvailable,
    String? sourceName,
    String? sourceUrl,
    DateTime? sourceAsOf,
    int? openingBid,
    int? listPrice,

    /// Estimated equity in dollars (value minus debt / bid / ask).
    int? estimatedEquity,
    @Default(0) int beds,
    @Default(0) double baths,
    int? sqft,

    /// Lot size in square feet.
    int? lotSize,
    int? yearBuilt,
    @Default(PropertyType.singleFamily) PropertyType propertyType,
    String? apn,
    String? lender,
    String? trustee,
    String? caseNumber,
    DateTime? defaultDate,
    DateTime? auctionDate,
    DateTime? reoDate,
    @Default(<String>[]) List<String> imageUrls,
    required DateTime lastUpdated,
    @Default(<StatusEvent>[]) List<StatusEvent> statusHistory,
  }) = _Property;

  factory Property.fromJson(Map<String, dynamic> json) =>
      _$PropertyFromJson(json);

  GeoPoint get location => GeoPoint(lat: lat, lng: lng);

  /// The price that matters for this stage: opening bid at auction, list
  /// price once bank-owned, otherwise the estimated value.
  int get headlinePrice => switch (stage) {
    PropertyStage.auction => openingBid ?? estimatedValue,
    PropertyStage.bankOwned => listPrice ?? estimatedValue,
    _ => listPrice ?? openingBid ?? estimatedValue,
  };

  String get headlinePriceLabel => switch (stage) {
    PropertyStage.auction when openingBid != null => 'Opening bid',
    PropertyStage.bankOwned when listPrice != null => 'List price',
    _ when listPrice != null => 'List price',
    _ => 'Est. value',
  };

  /// Equity as a percentage of estimated value (0–100).
  double? get equityPercent {
    if (estimatedEquity == null || estimatedValue <= 0) return null;
    return estimatedEquity! / estimatedValue * 100;
  }

  /// When the property first appeared in the dataset.
  DateTime get addedAt =>
      statusHistory.isEmpty ? lastUpdated : statusHistory.first.date;

  /// Upcoming auction date, or null if none / already past.
  DateTime? upcomingAuction({DateTime? now}) {
    final a = auctionDate;
    if (a == null) return null;
    final n = now ?? DateTime.now();
    return a.isAfter(DateTime(n.year, n.month, n.day)) ? a : null;
  }
}
