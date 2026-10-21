import 'package:freezed_annotation/freezed_annotation.dart';

import '../../property/domain/property.dart';
import '../../property/domain/property_stage.dart';

part 'watchlist_entry.freezed.dart';

/// A saved property plus the snapshot used to detect status changes.
@freezed
abstract class WatchlistEntry with _$WatchlistEntry {
  const WatchlistEntry._();

  const factory WatchlistEntry({
    required String propertyId,
    required DateTime savedAt,

    /// Property state when the user last acknowledged it.
    required PropertyStage snapshotStage,
    DateTime? snapshotAuctionDate,
    int? snapshotPrice,
    @Default(<String>[]) List<String> tags,
  }) = _WatchlistEntry;

  /// Raw differences between the snapshot and [current]. Turning these into
  /// copy ("Auction date moved", "Now bank-owned") is the watchlist UI's job.
  WatchlistChanges changesSince(Property current) => WatchlistChanges(
    stageChanged: current.stage != snapshotStage,
    auctionDateChanged: !_sameInstant(current.auctionDate, snapshotAuctionDate),
    priceChanged: current.headlinePrice != snapshotPrice,
    previousStage: snapshotStage,
    previousAuctionDate: snapshotAuctionDate,
    previousPrice: snapshotPrice,
  );

  /// The database returns local-time values at second precision while
  /// property data is UTC, so `==` would report false changes.
  static bool _sameInstant(DateTime? a, DateTime? b) {
    if (a == null || b == null) return a == b;
    return a.millisecondsSinceEpoch ~/ 1000 == b.millisecondsSinceEpoch ~/ 1000;
  }
}

class WatchlistChanges {
  const WatchlistChanges({
    required this.stageChanged,
    required this.auctionDateChanged,
    required this.priceChanged,
    required this.previousStage,
    this.previousAuctionDate,
    this.previousPrice,
  });

  final bool stageChanged;
  final bool auctionDateChanged;
  final bool priceChanged;
  final PropertyStage previousStage;
  final DateTime? previousAuctionDate;
  final int? previousPrice;

  bool get any => stageChanged || auctionDateChanged || priceChanged;
}

@freezed
abstract class PropertyNote with _$PropertyNote {
  const factory PropertyNote({
    required int id,
    required String propertyId,
    required String body,
    required DateTime createdAt,
  }) = _PropertyNote;
}
