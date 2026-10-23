// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  street: json['street'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  zip: json['zip'] as String,
  county: json['county'] as String,
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'street': instance.street,
  'city': instance.city,
  'state': instance.state,
  'zip': instance.zip,
  'county': instance.county,
};

_StatusEvent _$StatusEventFromJson(Map<String, dynamic> json) => _StatusEvent(
  date: DateTime.parse(json['date'] as String),
  stage: $enumDecode(_$PropertyStageEnumMap, json['stage']),
  title: json['title'] as String,
);

Map<String, dynamic> _$StatusEventToJson(_StatusEvent instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'stage': _$PropertyStageEnumMap[instance.stage]!,
      'title': instance.title,
    };

const _$PropertyStageEnumMap = {
  PropertyStage.preForeclosure: 'pre_foreclosure',
  PropertyStage.auction: 'auction',
  PropertyStage.bankOwned: 'bank_owned',
  PropertyStage.soldRemoved: 'sold_removed',
};

_Property _$PropertyFromJson(Map<String, dynamic> json) => _Property(
  id: json['id'] as String,
  address: Address.fromJson(json['address'] as Map<String, dynamic>),
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
  stage: $enumDecode(_$PropertyStageEnumMap, json['stage']),
  estimatedValue: (json['estimatedValue'] as num).toInt(),
  priceAvailable: json['priceAvailable'] as bool? ?? true,
  sourceName: json['sourceName'] as String?,
  sourceUrl: json['sourceUrl'] as String?,
  sourceAsOf: json['sourceAsOf'] == null
      ? null
      : DateTime.parse(json['sourceAsOf'] as String),
  openingBid: (json['openingBid'] as num?)?.toInt(),
  listPrice: (json['listPrice'] as num?)?.toInt(),
  estimatedEquity: (json['estimatedEquity'] as num?)?.toInt(),
  beds: (json['beds'] as num?)?.toInt() ?? 0,
  baths: (json['baths'] as num?)?.toDouble() ?? 0,
  sqft: (json['sqft'] as num?)?.toInt(),
  lotSize: (json['lotSize'] as num?)?.toInt(),
  yearBuilt: (json['yearBuilt'] as num?)?.toInt(),
  propertyType:
      $enumDecodeNullable(_$PropertyTypeEnumMap, json['propertyType']) ??
      PropertyType.singleFamily,
  apn: json['apn'] as String?,
  lender: json['lender'] as String?,
  trustee: json['trustee'] as String?,
  caseNumber: json['caseNumber'] as String?,
  defaultDate: json['defaultDate'] == null
      ? null
      : DateTime.parse(json['defaultDate'] as String),
  auctionDate: json['auctionDate'] == null
      ? null
      : DateTime.parse(json['auctionDate'] as String),
  reoDate: json['reoDate'] == null
      ? null
      : DateTime.parse(json['reoDate'] as String),
  imageUrls:
      (json['imageUrls'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  lastUpdated: DateTime.parse(json['lastUpdated'] as String),
  statusHistory:
      (json['statusHistory'] as List<dynamic>?)
          ?.map((e) => StatusEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StatusEvent>[],
);

Map<String, dynamic> _$PropertyToJson(_Property instance) => <String, dynamic>{
  'id': instance.id,
  'address': instance.address.toJson(),
  'lat': instance.lat,
  'lng': instance.lng,
  'stage': _$PropertyStageEnumMap[instance.stage]!,
  'estimatedValue': instance.estimatedValue,
  'priceAvailable': instance.priceAvailable,
  'sourceName': ?instance.sourceName,
  'sourceUrl': ?instance.sourceUrl,
  'sourceAsOf': ?instance.sourceAsOf?.toIso8601String(),
  'openingBid': ?instance.openingBid,
  'listPrice': ?instance.listPrice,
  'estimatedEquity': ?instance.estimatedEquity,
  'beds': instance.beds,
  'baths': instance.baths,
  'sqft': ?instance.sqft,
  'lotSize': ?instance.lotSize,
  'yearBuilt': ?instance.yearBuilt,
  'propertyType': _$PropertyTypeEnumMap[instance.propertyType]!,
  'apn': ?instance.apn,
  'lender': ?instance.lender,
  'trustee': ?instance.trustee,
  'caseNumber': ?instance.caseNumber,
  'defaultDate': ?instance.defaultDate?.toIso8601String(),
  'auctionDate': ?instance.auctionDate?.toIso8601String(),
  'reoDate': ?instance.reoDate?.toIso8601String(),
  'imageUrls': instance.imageUrls,
  'lastUpdated': instance.lastUpdated.toIso8601String(),
  'statusHistory': instance.statusHistory.map((e) => e.toJson()).toList(),
};

const _$PropertyTypeEnumMap = {
  PropertyType.singleFamily: 'single_family',
  PropertyType.condo: 'condo',
  PropertyType.townhouse: 'townhouse',
  PropertyType.multiFamily: 'multi_family',
  PropertyType.land: 'land',
};
