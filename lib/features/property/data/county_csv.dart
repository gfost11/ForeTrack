import '../domain/property.dart';
import '../domain/property_stage.dart';

/// A row the importer could not turn into a [Property].
class SkippedRow {
  const SkippedRow(this.line, this.reason);

  /// 1-based line in the file (the header is line 1).
  final int line;
  final String reason;

  @override
  String toString() => 'line $line: $reason';
}

class CountyCsvResult {
  const CountyCsvResult(this.properties, this.skipped);
  final List<Property> properties;
  final List<SkippedRow> skipped;
}

/// Maps a county foreclosure CSV export to [Property] rows.
///
/// Headers are matched case-insensitively, ignoring spaces and punctuation,
/// and common county column names are accepted (see [_aliases]). Required:
/// street, city, state, zip, latitude, longitude, and at least one price
/// (estimated value, list price, or opening bid). Rows missing any of them
/// are reported in [CountyCsvResult.skipped] instead of failing the import.
///
/// The stage comes from a `stage` column when present, otherwise from the
/// dates: an REO date means bank-owned, an auction date means auction, and
/// anything else is pre-foreclosure.
abstract final class CountyCsv {
  static CountyCsvResult parse(String text, {required DateTime now}) {
    final rows = parseRows(text);
    if (rows.isEmpty) return const CountyCsvResult([], []);

    final columns = <String, int>{};
    for (final (i, name) in rows.first.indexed) {
      final field = _aliases[_normalize(name)];
      if (field != null) columns.putIfAbsent(field, () => i);
    }

    final properties = <Property>[];
    final skipped = <SkippedRow>[];
    final seen = <String>{};
    for (var r = 1; r < rows.length; r++) {
      final row = rows[r];
      if (row.every((c) => c.trim().isEmpty)) continue;
      String? get(String field) {
        final i = columns[field];
        if (i == null || i >= row.length) return null;
        final v = row[i].trim();
        return v.isEmpty ? null : v;
      }

      try {
        final p = _toProperty(get, now: now);
        if (!seen.add(p.id)) {
          skipped.add(SkippedRow(r + 1, 'duplicate id ${p.id}'));
          continue;
        }
        properties.add(p);
      } on FormatException catch (e) {
        skipped.add(SkippedRow(r + 1, e.message));
      }
    }
    return CountyCsvResult(properties, skipped);
  }

  static Property _toProperty(
    String? Function(String field) get, {
    required DateTime now,
  }) {
    String req(String field) =>
        get(field) ?? (throw FormatException('missing $field'));

    final street = req('street');
    final city = req('city');
    final state = req('state').toUpperCase();
    final zip = req('zip');
    final lat = _double(req('lat'), 'lat');
    final lng = _double(req('lng'), 'lng');
    if (lat.abs() > 90 || lng.abs() > 180) {
      throw const FormatException('coordinates out of range');
    }

    final openingBid = _int(get('openingBid'), 'opening bid');
    final listPrice = _int(get('listPrice'), 'list price');
    final value =
        _int(get('estimatedValue'), 'estimated value') ??
        listPrice ??
        openingBid ??
        (throw const FormatException('missing a price'));
    final defaultDate = _date(get('defaultDate'), 'default date');
    final auctionDate = _date(get('auctionDate'), 'auction date');
    final reoDate = _date(get('reoDate'), 'REO date');
    final stage = switch (get('stage')) {
      final s? => _stage(s),
      null when reoDate != null => PropertyStage.bankOwned,
      null when auctionDate != null => PropertyStage.auction,
      null => PropertyStage.preForeclosure,
    };
    final apn = get('apn');
    final caseNumber = get('caseNumber');
    final lastUpdated =
        _date(get('lastUpdated'), 'last updated') ??
        [
          ?defaultDate,
          ?reoDate,
        ].fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a) ??
        now;

    return Property(
      id:
          get('id') ??
          'csv-${_slug(apn ?? caseNumber ?? '$street $city $state $zip')}',
      address: Address(
        street: street,
        city: city,
        state: state,
        zip: zip,
        county: get('county') ?? '',
      ),
      lat: lat,
      lng: lng,
      stage: stage,
      estimatedValue: value,
      openingBid: openingBid,
      listPrice: listPrice,
      // Without an equity column, estimate it from the price a buyer pays.
      estimatedEquity:
          _int(get('estimatedEquity'), 'estimated equity') ??
          switch (listPrice ?? openingBid) {
            final price? when price != value => value - price,
            _ => null,
          },
      beds: _int(get('beds'), 'beds') ?? 0,
      baths: get('baths') == null ? 0 : _double(get('baths')!, 'baths'),
      sqft: _int(get('sqft'), 'sqft'),
      lotSize: _int(get('lotSize'), 'lot size'),
      yearBuilt: _int(get('yearBuilt'), 'year built'),
      propertyType: switch (get('propertyType')) {
        final t? => _propertyType(t),
        null => PropertyType.singleFamily,
      },
      apn: apn,
      lender: get('lender'),
      trustee: get('trustee'),
      caseNumber: caseNumber,
      defaultDate: defaultDate,
      auctionDate: auctionDate,
      reoDate: reoDate,
      imageUrls: [
        for (final url in (get('imageUrls') ?? '').split('|'))
          if (url.trim().isNotEmpty) url.trim(),
      ],
      lastUpdated: lastUpdated,
      statusHistory: [
        if (defaultDate != null)
          StatusEvent(
            date: defaultDate,
            stage: PropertyStage.preForeclosure,
            title: 'Foreclosure filed',
          ),
        if (reoDate != null)
          StatusEvent(
            date: reoDate,
            stage: PropertyStage.bankOwned,
            title: 'Reverted to lender at auction',
          ),
      ],
    );
  }

  /// RFC 4180 rows: quoted fields may hold commas, newlines, and `""`.
  static List<List<String>> parseRows(String text) {
    final rows = <List<String>>[];
    var row = <String>[];
    final field = StringBuffer();
    var quoted = false;
    var i = text.startsWith('﻿') ? 1 : 0;

    void endField() {
      row.add(field.toString());
      field.clear();
    }

    void endRow() {
      endField();
      rows.add(row);
      row = <String>[];
    }

    for (; i < text.length; i++) {
      final c = text[i];
      if (quoted) {
        if (c != '"') {
          field.write(c);
        } else if (i + 1 < text.length && text[i + 1] == '"') {
          field.write('"');
          i++;
        } else {
          quoted = false;
        }
      } else if (c == '"') {
        quoted = true;
      } else if (c == ',') {
        endField();
      } else if (c == '\n' || c == '\r') {
        if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
        endRow();
      } else {
        field.write(c);
      }
    }
    if (field.isNotEmpty || row.isNotEmpty) endRow();
    return rows;
  }

  static String _normalize(String header) =>
      header.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');

  static String _slug(String s) => s
      .toLowerCase()
      .replaceAll(RegExp('[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-|-$'), '');

  static double _double(String s, String field) =>
      double.tryParse(s.replaceAll(RegExp(r'[\s$,]'), '')) ??
      (throw FormatException('invalid $field "$s"'));

  static int? _int(String? s, String field) =>
      s == null ? null : _double(s, field).round();

  /// `2026-03-14`, `2026-03-14T10:00:00Z`, or US `3/14/2026`.
  static DateTime? _date(String? s, String field) {
    if (s == null) return null;
    if (DateTime.tryParse(s) case final d?) return d;
    final us = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})$').firstMatch(s);
    if (us != null) {
      return DateTime(int.parse(us[3]!), int.parse(us[1]!), int.parse(us[2]!));
    }
    throw FormatException('invalid $field "$s"');
  }

  static PropertyStage _stage(String s) {
    final n = _normalize(s);
    if (n.contains('reo') || n.contains('bank') || n.contains('lender')) {
      return PropertyStage.bankOwned;
    }
    if (n.contains('sold') || n.contains('removed') || n.contains('cancel')) {
      return PropertyStage.soldRemoved;
    }
    if (n.contains('auction') || n.contains('sale')) {
      return PropertyStage.auction;
    }
    if (n.contains('pre') ||
        n.contains('default') ||
        n.contains('lispendens') ||
        n == 'nod') {
      return PropertyStage.preForeclosure;
    }
    throw FormatException('unknown stage "$s"');
  }

  static PropertyType _propertyType(String s) {
    final n = _normalize(s);
    if (n.contains('condo')) return PropertyType.condo;
    if (n.contains('town')) return PropertyType.townhouse;
    if (n.contains('multi') || n.contains('duplex') || n.contains('plex')) {
      return PropertyType.multiFamily;
    }
    if (n.contains('land') || n.contains('lot') || n.contains('vacant')) {
      return PropertyType.land;
    }
    return PropertyType.singleFamily;
  }

  static final _aliases = <String, String>{
    for (final MapEntry(:key, :value) in const {
      'id': ['id', 'propertyid', 'recordid'],
      'street': ['street', 'address', 'propertyaddress', 'situsaddress'],
      'city': ['city', 'propertycity', 'situscity'],
      'state': ['state', 'st', 'propertystate'],
      'zip': ['zip', 'zipcode', 'postalcode', 'propertyzip'],
      'county': ['county', 'parish'],
      'lat': ['lat', 'latitude'],
      'lng': ['lng', 'lon', 'long', 'longitude'],
      'stage': ['stage', 'status', 'foreclosurestatus', 'documenttype'],
      'estimatedValue': [
        'estimatedvalue',
        'value',
        'marketvalue',
        'assessedvalue',
        'appraisedvalue',
      ],
      'openingBid': ['openingbid', 'minimumbid', 'startingbid'],
      'listPrice': ['listprice', 'askingprice', 'price'],
      'estimatedEquity': ['estimatedequity', 'equity'],
      'beds': ['beds', 'bedrooms'],
      'baths': ['baths', 'bathrooms'],
      'sqft': ['sqft', 'squarefeet', 'livingarea', 'buildingsqft'],
      'lotSize': ['lotsize', 'lotsqft'],
      'yearBuilt': ['yearbuilt'],
      'propertyType': ['propertytype', 'type', 'landuse'],
      'apn': ['apn', 'parcel', 'parcelid', 'parcelnumber'],
      'lender': ['lender', 'plaintiff', 'beneficiary'],
      'trustee': ['trustee'],
      'caseNumber': ['casenumber', 'case', 'caseno', 'docketnumber'],
      'defaultDate': ['defaultdate', 'filingdate', 'recordingdate', 'filed'],
      'auctionDate': ['auctiondate', 'saledate', 'sheriffsaledate'],
      'reoDate': ['reodate'],
      'lastUpdated': ['lastupdated', 'updated', 'updatedat'],
      'imageUrls': ['imageurls', 'imageurl', 'photourl', 'photos'],
    }.entries)
      for (final alias in value) alias: key,
  };
}
