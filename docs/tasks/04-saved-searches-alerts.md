# 04 · Saved Searches & Alerts

**Workstream C** · Branch: `feature/04-saved-searches-alerts`

## Goal
"Never miss a new one." Save any filter + area, and get a local push
notification when new matching properties appear.

## Files
- `lib/core/services/notification_service.dart`: wrapper over
  `flutter_local_notifications` 22 (`initialize(settings: ...)`,
  `show(id:, title:, body:, notificationDetails:, payload:)`; note the
  **named** parameters in v22). Android channel "New foreclosures"; request
  permission (Android 13+ `requestNotificationsPermission()`, iOS
  `requestPermissions`). Provide it via a keepAlive provider.
- `lib/features/search/application/alert_checker.dart`: the check logic
  (pure-ish, testable).
- `lib/features/search/application/background_refresh.dart`: the mock
  scheduler.
- `lib/features/search/presentation/save_search_sheet.dart` and
  `saved_searches_list.dart` (embedded by Workstream B in the Watchlist tab).
- Initialize notifications and start the refresher in `main.dart` / `app.dart`.

## Reuse
`savedSearchRepositoryProvider` (`create`, `recordCheck`, `markSeen`,
`setAlertsEnabled`, `delete`), `SavedSearch`, `PropertyFilterEngine`,
`propertyRepositoryProvider` (and `SimulatesMarketActivity`),
`dataRevisionProvider`, `settingsProvider.savedSearchAlerts` /
`watchlistAlerts`, `scanControllerProvider` (current area),
`AppFilterChip`, `EmptyState`, `TagPill`.

## Requirements
1. **Save a search** from:
   - Scan sheet header: a "Save this area" action. `ScanSheetHeader` has a
     `trailing` slot for it. Saves the current `RadiusArea` (center + radius)
     and `activePropertyFilterProvider`.
   - Search tab (hook for Workstream B): saves the query + filters.
   Sheet: name (prefilled, e.g. "Auctions near Baton Rouge"), summary of
   criteria, an alerts toggle, then **Save**. Seed `knownIds` with the current
   matches so only *new* ones alert.
2. **Alert check** (`AlertChecker.run()`):
   - For each alert-enabled search, fetch matches (`searchByRadius` when it
     has an area, else `searchByQuery`), diff against `knownIds`, call
     `recordCheck`, and if anything is new, notify:
     "3 new foreclosures · BR auctions" (body: first address + price). The
     payload is the saved search id.
   - Watchlist status changes (if `watchlistAlerts`): use
     `getUpdatesSince(lastCheck)` ∩ watchlist ids → "Auction date moved:
     123 Main St".
   - After a check, `ref.read(dataRevisionProvider.notifier).bump()`.
3. **Mock background refresh:** in MVP, a foreground `Timer.periodic`
   (~2 min) plus a run on app resume (`AppLifecycleListener`). Before each
   check, if the repo implements `SimulatesMarketActivity`, call
   `simulateActivity()` so there's something to find. *(Done since: a
   `workmanager` periodic task in `background_alerts.dart` runs the same
   check while the app is closed; see README → Background alerts.)*
4. **Saved searches list:** name, criteria summary (`filter.describe()` labels
   + area radius), "N new" badge (`unseenCount`), alerts bell toggle, swipe to
   delete. Tapping applies it: set `activePropertyFilterProvider`, then either
   go to Scan and `scanRadius(center, radiusMiles:)` or go to Search with the
   query. Then `markSeen`.
5. Tapping a notification deep-links to the saved search (Scan or Search).
6. A Settings action "Run alert check now" (coordinate with task 06) for demos.

## Acceptance criteria
- [ ] Save from Scan and from Search; both appear in the list
- [ ] "Run alert check now" → a notification appears on Android and iOS and
      the list shows "1 new"
- [ ] No alert for properties that matched when the search was saved
- [ ] Toggling alerts off stops notifications for that search; global toggles
      in Settings are respected
- [ ] Notification permission denial is handled gracefully (in-app banner)

## Tests
- `test/features/search/alert_checker_test.dart`: in-memory DB + mock repo
  with fixed clock/seed. Save a search, run `simulateActivity`, run the
  checker → reports the new id once; second run reports nothing. Inject a
  fake notifier (don't call the real plugin in tests).
