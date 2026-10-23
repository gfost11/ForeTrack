import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/formatters.dart';
import '../../property/domain/property.dart';
import '../../property/domain/property_stage.dart';

part 'property_filter.freezed.dart';
part 'property_filter.g.dart';

enum SortOption {
  newest('Newest'),
  auctionSoonest('Auction date: soonest'),
  highestEquity('Highest equity'),
  lowestPrice('Lowest price');

  const SortOption(this.label);

  final String label;
}

@freezed
abstract class PropertyFilter with _$PropertyFilter {
  const PropertyFilter._();

  const factory PropertyFilter({
    /// Free text matched against address, city, ZIP, county and APN.
    @Default('') String query,

    /// Empty means every active stage (sold/removed is hidden by default).
    @Default(<PropertyStage>{}) Set<PropertyStage> stages,
    int? minPrice,
    int? maxPrice,
    int? minBeds,
    double? minBaths,
    @Default(<PropertyType>{}) Set<PropertyType> propertyTypes,
    DateTime? auctionFrom,
    DateTime? auctionTo,

    /// Minimum estimated equity as a percentage of value (0–100).
    double? minEquityPercent,
    @Default(SortOption.newest) SortOption sort,
  }) = _PropertyFilter;

  factory PropertyFilter.fromJson(Map<String, dynamic> json) =>
      _$PropertyFilterFromJson(json);

  /// Number of narrowing criteria (excludes query and sort).
  int get activeCount => describe().length;

  bool get hasCriteria => activeCount > 0;

  /// Human-readable list of active criteria, each with a way to remove it.
  /// Drives the removable filter chips.
  List<ActiveFilter> describe() {
    final out = <ActiveFilter>[];
    for (final s in stages) {
      out.add(
        ActiveFilter(
          s.label,
          () => copyWith(stages: {...stages}..remove(s)),
          stage: s,
        ),
      );
    }
    if (minPrice != null || maxPrice != null) {
      final label = switch ((minPrice, maxPrice)) {
        (final min?, final max?) =>
          '${Formatters.moneyCompact(min)}–${Formatters.moneyCompact(max)}',
        (final min?, null) => '${Formatters.moneyCompact(min)}+',
        (null, final max?) => 'Up to ${Formatters.moneyCompact(max)}',
        _ => '',
      };
      out.add(
        ActiveFilter(label, () => copyWith(minPrice: null, maxPrice: null)),
      );
    }
    if (minBeds != null) {
      out.add(ActiveFilter('$minBeds+ beds', () => copyWith(minBeds: null)));
    }
    if (minBaths != null) {
      final b = minBaths! % 1 == 0 ? minBaths!.toInt().toString() : '$minBaths';
      out.add(ActiveFilter('$b+ baths', () => copyWith(minBaths: null)));
    }
    for (final t in propertyTypes) {
      out.add(
        ActiveFilter(
          t.label,
          () => copyWith(propertyTypes: {...propertyTypes}..remove(t)),
        ),
      );
    }
    if (auctionFrom != null || auctionTo != null) {
      final label = switch ((auctionFrom, auctionTo)) {
        (final a?, final b?) =>
          'Auction ${Formatters.shortDate(a)}–${Formatters.shortDate(b)}',
        (final a?, null) => 'Auction after ${Formatters.shortDate(a)}',
        (null, final b?) => 'Auction by ${Formatters.shortDate(b)}',
        _ => '',
      };
      out.add(
        ActiveFilter(label, () => copyWith(auctionFrom: null, auctionTo: null)),
      );
    }
    if (minEquityPercent != null) {
      out.add(
        ActiveFilter(
          '${minEquityPercent!.round()}%+ equity',
          () => copyWith(minEquityPercent: null),
        ),
      );
    }
    return out;
  }
}

class ActiveFilter {
  const ActiveFilter(this.label, this.remove, {this.stage});

  final String label;

  /// Returns the filter with this criterion removed.
  final PropertyFilter Function() remove;

  /// Set for stage criteria so chips can show the stage color.
  final PropertyStage? stage;
}

/// Pure filtering and sorting so every data source (mock, API, CSV) and the
/// alert checker behave identically.
abstract final class PropertyFilterEngine {
  static List<Property> apply(
    Iterable<Property> input,
    PropertyFilter filter, {
    DateTime? now,
  }) {
    final tokens = tokenize(filter.query);
    final list = input
        .where((p) => matches(p, filter, tokens: tokens))
        .toList(growable: false);
    return sort(list, filter.sort, now: now);
  }

  static List<String> tokenize(String query) => query
      .toLowerCase()
      .replaceAll(',', ' ')
      .split(RegExp(r'\s+'))
      .where((t) => t.isNotEmpty)
      .toList();

  static bool matchesQuery(Property p, List<String> tokens) {
    if (tokens.isEmpty) return true;
    final a = p.address;
    final haystack = [
      a.street,
      a.city,
      a.state,
      a.zip,
      a.county,
      p.apn ?? '',
    ].join(' ').toLowerCase();
    return tokens.every(haystack.contains);
  }

  static bool matches(Property p, PropertyFilter f, {List<String>? tokens}) {
    if (!matchesQuery(p, tokens ?? tokenize(f.query))) return false;

    final stages = f.stages.isEmpty ? PropertyStage.active : f.stages;
    if (!stages.contains(p.stage)) return false;

    final price = p.headlinePrice;
    if ((f.minPrice != null || f.maxPrice != null) && !p.priceAvailable) {
      return false;
    }
    if (f.minPrice != null && price < f.minPrice!) return false;
    if (f.maxPrice != null && price > f.maxPrice!) return false;

    if (f.minBeds != null && p.beds < f.minBeds!) return false;
    if (f.minBaths != null && p.baths < f.minBaths!) return false;

    if (f.propertyTypes.isNotEmpty &&
        !f.propertyTypes.contains(p.propertyType)) {
      return false;
    }

    if (f.auctionFrom != null || f.auctionTo != null) {
      final a = p.auctionDate;
      if (a == null) return false;
      if (f.auctionFrom != null && a.isBefore(_startOfDay(f.auctionFrom!))) {
        return false;
      }
      if (f.auctionTo != null && !a.isBefore(_endOfDay(f.auctionTo!))) {
        return false;
      }
    }

    if (f.minEquityPercent != null) {
      final e = p.equityPercent;
      if (e == null || e < f.minEquityPercent!) return false;
    }
    return true;
  }

  static List<Property> sort(
    List<Property> list,
    SortOption sort, {
    DateTime? now,
  }) {
    final sorted = [...list];
    int byId(Property a, Property b) => a.id.compareTo(b.id);
    switch (sort) {
      case SortOption.newest:
        sorted.sort((a, b) {
          final c = b.addedAt.compareTo(a.addedAt);
          return c != 0 ? c : byId(a, b);
        });
      case SortOption.auctionSoonest:
        // Upcoming auctions first (soonest first), then everything else.
        sorted.sort((a, b) {
          final da = a.upcomingAuction(now: now);
          final db = b.upcomingAuction(now: now);
          if (da == null && db == null) return byId(a, b);
          if (da == null) return 1;
          if (db == null) return -1;
          final c = da.compareTo(db);
          return c != 0 ? c : byId(a, b);
        });
      case SortOption.highestEquity:
        sorted.sort((a, b) {
          final c = (b.equityPercent ?? -1).compareTo(a.equityPercent ?? -1);
          return c != 0 ? c : byId(a, b);
        });
      case SortOption.lowestPrice:
        sorted.sort((a, b) {
          final c = a.headlinePrice.compareTo(b.headlinePrice);
          return c != 0 ? c : byId(a, b);
        });
    }
    return sorted;
  }

  static DateTime _startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _endOfDay(DateTime d) =>
      DateTime(d.year, d.month, d.day).add(const Duration(days: 1));
}
