import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/features/property/data/county_csv.dart';
import 'package:foretrackp1/features/property/data/csv_property_repository.dart';
import 'package:foretrackp1/features/property/domain/property_stage.dart';

final _now = DateTime.utc(2026, 10, 20, 12);

void main() {
  group('CountyCsv.parseRows', () {
    test('handles quotes, escaped quotes, commas, CRLF and a BOM', () {
      final rows = CountyCsv.parseRows(
        '﻿a,b\r\n"1, Main","say ""hi"""\r\n"multi\nline",x',
      );
      expect(rows, [
        ['a', 'b'],
        ['1, Main', 'say "hi"'],
        ['multi\nline', 'x'],
      ]);
    });
  });

  group('CountyCsv.parse', () {
    const header =
        'Case Number,Parcel ID,Property Address,City,State,Zip Code,County,'
        'Latitude,Longitude,Status,Filing Date,Sale Date,Minimum Bid,Market Value';

    test('maps county column names to properties', () {
      final result = CountyCsv.parse(
        '$header\n'
        'C-1,P-1,12 Oak St,Houston,tx,77002,Harris,29.76,-95.36,'
        'Trustee Sale,3/2/2026,2026-11-04,"\$95,000","\$180,000"',
        now: _now,
      );
      expect(result.skipped, isEmpty);
      final p = result.properties.single;
      expect(p.id, 'csv-p-1');
      expect(p.address.oneLine, '12 Oak St, Houston, TX 77002');
      expect(p.stage, PropertyStage.auction);
      expect(p.openingBid, 95000);
      expect(p.estimatedValue, 180000);
      expect(p.estimatedEquity, 85000, reason: 'value minus opening bid');
      expect(p.defaultDate, DateTime(2026, 3, 2));
      expect(p.auctionDate, DateTime.parse('2026-11-04'));
      expect(p.statusHistory.single.stage, PropertyStage.preForeclosure);
    });

    test('infers the stage from dates when there is no status', () {
      final result = CountyCsv.parse(
        'street,city,state,zip,lat,lng,value,sale_date,reo_date\n'
        '1 A St,X,LA,70001,30,-91,100000,,\n'
        '2 A St,X,LA,70001,30,-91,100000,2026-11-01,\n'
        '3 A St,X,LA,70001,30,-91,100000,2026-01-01,2026-01-05\n',
        now: _now,
      );
      expect(
        result.properties.map((p) => p.estimatedEquity),
        everyElement(isNull),
        reason: 'no bid or list price to compare with',
      );
      expect(result.properties.map((p) => p.stage), [
        PropertyStage.preForeclosure,
        PropertyStage.auction,
        PropertyStage.bankOwned,
      ]);
    });

    test('skips invalid rows with line numbers instead of failing', () {
      final result = CountyCsv.parse(
        'street,city,state,zip,lat,lng,value\n'
        '1 A St,X,LA,70001,30,-91,100000\n'
        ',X,LA,70001,30,-91,100000\n'
        '2 A St,X,LA,70001,abc,-91,100000\n'
        '3 A St,X,LA,70001,30,-91,\n'
        '1 A St,X,LA,70001,30,-91,100000\n',
        now: _now,
      );
      expect(result.properties, hasLength(1));
      expect(result.skipped.map((s) => s.line), [3, 4, 5, 6]);
      expect(result.skipped.first.reason, 'missing street');
      expect(result.skipped.last.reason, startsWith('duplicate id'));
    });

    test('bundled sample file imports cleanly', () {
      final result = CountyCsv.parse(
        File('assets/data/sample_county.csv').readAsStringSync(),
        now: _now,
      );
      expect(result.skipped, isEmpty);
      expect(result.properties, hasLength(5));
    });
  });

  group('CsvPropertyRepository', () {
    test('reloads and marks new and changed rows as updated', () async {
      var now = _now;
      var csv =
          'id,street,city,state,zip,lat,lng,value\n'
          'a,1 A St,X,LA,70001,30,-91,100000\n'
          'b,2 A St,X,LA,70001,30,-91,100000\n';
      final repo = CsvPropertyRepository(
        loadCsv: () async => csv,
        reloadEvery: const Duration(minutes: 15),
        clock: () => now,
      );
      expect(await repo.getByIds(['a', 'b']), hasLength(2));
      final firstLoad = now;

      csv =
          'id,street,city,state,zip,lat,lng,value\n'
          'a,1 A St,X,LA,70001,30,-91,100000\n'
          'b,2 A St,X,LA,70001,30,-91,90000\n'
          'c,3 A St,X,LA,70001,30,-91,100000\n';
      now = now.add(const Duration(minutes: 5));
      expect(await repo.getById('c'), isNull, reason: 'not stale yet');

      now = now.add(const Duration(minutes: 15));
      final updates = await repo.getUpdatesSince(firstLoad);
      expect(updates.map((p) => p.id).toSet(), {'b', 'c'});
      expect((await repo.getById('b'))!.estimatedValue, 90000);
    });

    test('keeps serving the last good data when a reload fails', () async {
      var now = _now;
      var fail = false;
      final repo = CsvPropertyRepository(
        loadCsv: () async {
          if (fail) throw Exception('network');
          return 'id,street,city,state,zip,lat,lng,value\n'
              'a,1 A St,X,LA,70001,30,-91,100000\n';
        },
        reloadEvery: const Duration(minutes: 1),
        clock: () => now,
      );
      expect(await repo.getById('a'), isNotNull);
      fail = true;
      now = now.add(const Duration(minutes: 2));
      expect(await repo.getById('a'), isNotNull);
    });
  });
}
