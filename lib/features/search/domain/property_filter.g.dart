// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PropertyFilter _$PropertyFilterFromJson(Map<String, dynamic> json) =>
    _PropertyFilter(
      query: json['query'] as String? ?? '',
      stages:
          (json['stages'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$PropertyStageEnumMap, e))
              .toSet() ??
          const <PropertyStage>{},
      minPrice: (json['minPrice'] as num?)?.toInt(),
      maxPrice: (json['maxPrice'] as num?)?.toInt(),
      minBeds: (json['minBeds'] as num?)?.toInt(),
      minBaths: (json['minBaths'] as num?)?.toDouble(),
      propertyTypes:
          (json['propertyTypes'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$PropertyTypeEnumMap, e))
              .toSet() ??
          const <PropertyType>{},
      auctionFrom: json['auctionFrom'] == null
          ? null
          : DateTime.parse(json['auctionFrom'] as String),
      auctionTo: json['auctionTo'] == null
          ? null
          : DateTime.parse(json['auctionTo'] as String),
      minEquityPercent: (json['minEquityPercent'] as num?)?.toDouble(),
      sort:
          $enumDecodeNullable(_$SortOptionEnumMap, json['sort']) ??
          SortOption.newest,
    );

Map<String, dynamic> _$PropertyFilterToJson(_PropertyFilter instance) =>
    <String, dynamic>{
      'query': instance.query,
      'stages': instance.stages.map((e) => _$PropertyStageEnumMap[e]!).toList(),
      'minPrice': ?instance.minPrice,
      'maxPrice': ?instance.maxPrice,
      'minBeds': ?instance.minBeds,
      'minBaths': ?instance.minBaths,
      'propertyTypes': instance.propertyTypes
          .map((e) => _$PropertyTypeEnumMap[e]!)
          .toList(),
      'auctionFrom': ?instance.auctionFrom?.toIso8601String(),
      'auctionTo': ?instance.auctionTo?.toIso8601String(),
      'minEquityPercent': ?instance.minEquityPercent,
      'sort': _$SortOptionEnumMap[instance.sort]!,
    };

const _$PropertyStageEnumMap = {
  PropertyStage.preForeclosure: 'pre_foreclosure',
  PropertyStage.auction: 'auction',
  PropertyStage.bankOwned: 'bank_owned',
  PropertyStage.soldRemoved: 'sold_removed',
};

const _$PropertyTypeEnumMap = {
  PropertyType.singleFamily: 'single_family',
  PropertyType.condo: 'condo',
  PropertyType.townhouse: 'townhouse',
  PropertyType.multiFamily: 'multi_family',
  PropertyType.land: 'land',
};

const _$SortOptionEnumMap = {
  SortOption.newest: 'newest',
  SortOption.auctionSoonest: 'auctionSoonest',
  SortOption.highestEquity: 'highestEquity',
  SortOption.lowestPrice: 'lowestPrice',
};
