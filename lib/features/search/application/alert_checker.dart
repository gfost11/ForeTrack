import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/utils/formatters.dart';
import '../../property/data/property_providers.dart';
import '../../property/data/property_repository.dart';
import '../../property/domain/property.dart';
import '../../settings/application/settings_controller.dart';
import '../../watchlist/data/watchlist_repository.dart';
import '../data/saved_search_repository.dart';

part 'alert_checker.g.dart';

class AlertCheckResult {
  const AlertCheckResult(this.newMatches, this.watchlistChanges);
  final int newMatches;
  final int watchlistChanges;
}

class AlertChecker {
  AlertChecker({
    required this.searches,
    required this.watchlist,
    required this.properties,
    required this.notifications,
    required this.searchAlertsEnabled,
    required this.watchlistAlertsEnabled,
    required this.onDataChanged,
    this.loadNotifiedChanges,
    this.saveNotifiedChanges,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final SavedSearchRepository searches;
  final WatchlistRepository watchlist;
  final PropertyRepository properties;
  final NotificationService notifications;
  final bool Function() searchAlertsEnabled;
  final bool Function() watchlistAlertsEnabled;
  final void Function() onDataChanged;

  /// Persist which watchlist changes were already announced (property id ->
  /// [_changeKey]) so the background task and the app share it; without
  /// these it is kept in memory for this checker only. Null means no check
  /// has run yet.
  final Future<Map<String, String>?> Function()? loadNotifiedChanges;
  final Future<void> Function(Map<String, String>)? saveNotifiedChanges;

  final DateTime Function() _clock;
  Map<String, String>? _notified;

  /// The fields [WatchlistEntry.changesSince] compares, so one key per
  /// distinct changed state.
  static String _changeKey(Property p) => [
    p.stage.name,
    p.headlinePrice,
    if (p.auctionDate case final d?) d.millisecondsSinceEpoch ~/ 1000,
  ].join('|');

  Future<AlertCheckResult> run({bool simulate = false}) async {
    if (simulate && properties is SimulatesMarketActivity) {
      await (properties as SimulatesMarketActivity).simulateActivity();
    }
    final now = _clock();
    if (loadNotifiedChanges case final load?) {
      _notified = await load();
    }
    var newCount = 0;
    var watchCount = 0;
    if (searchAlertsEnabled()) {
      for (final search in await searches.getAlertEnabled()) {
        final matches = search.hasArea
            ? await properties.searchByRadius(
                search.center!,
                search.radiusMiles!,
                filter: search.filter,
              )
            : await properties.searchByQuery(
                search.filter.query,
                filter: search.filter,
              );
        // Ids carry their source, so a sample/HUD switch is visible here.
        // Don't infer it from unseenCount: that accumulates across checks
        // while knownIds only holds current matches, so normal turnover
        // would look like a switch and drop notifications.
        final sourceChanged = search.knownIds.any(
          (id) => id.startsWith('hud-reo-') != hudDataMode,
        );
        if (sourceChanged) {
          await searches.resetBaseline(
            search.id,
            matches.map((p) => p.id).toList(),
            now: now,
          );
          continue;
        }
        final previous = search.knownIds.toSet();
        final fresh = matches.where((p) => !previous.contains(p.id)).toList();
        await searches.recordCheck(
          search.id,
          knownIds: matches.map((p) => p.id).toList(),
          newMatches: fresh.length,
          now: now,
        );
        newCount += fresh.length;
        if (fresh.isNotEmpty) {
          await notifications.show(
            id: search.id,
            title: hudDataMode
                ? '${fresh.length} new HUD REO homes · ${search.name}'
                : '${fresh.length} new foreclosures · ${search.name}',
            body: fresh.first.priceAvailable
                ? '${fresh.first.address.street} · ${Formatters.moneyCompact(fresh.first.headlinePrice)}'
                : fresh.first.address.street,
            payload: 'search:${search.id}',
          );
        }
      }
    }
    // Compare saved snapshots with current data rather than relying on
    // lastUpdated: a freshly built repository (every background run) can't
    // tell which rows changed, and a reload can stamp rows after the check.
    final previous = _notified;
    final changed = <String, String>{};
    final saved = await watchlist.watchAll().first;
    if (saved.isNotEmpty) {
      final byId = {for (final entry in saved) entry.propertyId: entry};
      for (final property in await properties.getByIds(byId.keys)) {
        if (!byId[property.id]!.changesSince(property).any) continue;
        final key = _changeKey(property);
        changed[property.id] = key;
        // The first check only records a baseline; after that, announce
        // each changed state once until the user opens the property.
        if (previous == null ||
            previous[property.id] == key ||
            !watchlistAlertsEnabled()) {
          continue;
        }
        watchCount++;
        await notifications.show(
          id: property.id.hashCode & 0x7fffffff,
          title: 'Watchlist property changed',
          body: property.address.street,
          payload: 'property:${property.id}',
        );
      }
    }
    _notified = changed;
    await saveNotifiedChanges?.call(changed);
    onDataChanged();
    return AlertCheckResult(newCount, watchCount);
  }
}

@Riverpod(keepAlive: true)
AlertChecker alertChecker(Ref ref) => AlertChecker(
  searches: ref.read(savedSearchRepositoryProvider),
  watchlist: ref.read(watchlistRepositoryProvider),
  properties: ref.read(propertyRepositoryProvider),
  notifications: ref.read(notificationServiceProvider),
  searchAlertsEnabled: () => ref.read(settingsProvider).savedSearchAlerts,
  watchlistAlertsEnabled: () => ref.read(settingsProvider).watchlistAlerts,
  onDataChanged: () => ref.read(dataRevisionProvider.notifier).bump(),
  loadNotifiedChanges: () async {
    final prefs = ref.read(sharedPreferencesProvider);
    // The background task may have run in another isolate since.
    await prefs.reload();
    final raw = prefs.getString(_kNotifiedChanges);
    if (raw == null) return null;
    try {
      return (jsonDecode(raw) as Map<String, dynamic>).cast<String, String>();
    } on Object {
      return null;
    }
  },
  saveNotifiedChanges: (changes) => ref
      .read(sharedPreferencesProvider)
      .setString(_kNotifiedChanges, jsonEncode(changes)),
);

const _kNotifiedChanges = 'alerts.watchlistNotified';
