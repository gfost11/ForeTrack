import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/utils/formatters.dart';
import '../../property/data/property_providers.dart';
import '../../property/data/property_repository.dart';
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
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final SavedSearchRepository searches;
  final WatchlistRepository watchlist;
  final PropertyRepository properties;
  final NotificationService notifications;
  final bool Function() searchAlertsEnabled;
  final bool Function() watchlistAlertsEnabled;
  final void Function() onDataChanged;
  final DateTime Function() _clock;
  DateTime? _lastWatchCheck;

  Future<AlertCheckResult> run({bool simulate = false}) async {
    if (simulate && properties is SimulatesMarketActivity) {
      await (properties as SimulatesMarketActivity).simulateActivity();
    }
    final now = _clock();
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
    if (watchlistAlertsEnabled() && _lastWatchCheck != null) {
      final saved = await watchlist.watchAll().first;
      final byId = {for (final entry in saved) entry.propertyId: entry};
      for (final property in await properties.getUpdatesSince(
        _lastWatchCheck!,
      )) {
        final entry = byId[property.id];
        if (entry == null || !entry.changesSince(property).any) continue;
        watchCount++;
        await notifications.show(
          id: property.id.hashCode & 0x7fffffff,
          title: 'Watchlist property changed',
          body: property.address.street,
          payload: 'property:${property.id}',
        );
      }
    }
    _lastWatchCheck = now;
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
);
