# 05 · Drive Mode

**Workstream A** · Branch: `feature/05-drive-mode`

## Goal
For wholesalers "driving for dollars": while driving, surface foreclosures
within ~0.25 mi on huge, glanceable cards, with a gentle haptic when a new one
comes into range. Simple screen, battery-conscious.

## Files
- Replace `lib/features/scan/presentation/drive_mode_screen.dart` (route
  `/drive`, full screen, already wired to the Scan screen's car button).
- Add `lib/features/scan/application/drive_mode_controller.dart`.

## Reuse
`locationServiceProvider.positionStream(distanceFilterMeters: 25)`,
`LocationService.requestAccess`, `propertyRepositoryProvider.searchByRadius`,
`activePropertyFilterProvider` (respect stage filters), `Geo.distanceMiles`,
`Haptics.proximityAlert`, `settingsProvider.driveModeHaptics` /
`distanceUnit`, `StageBadge`, `AuctionUrgency`, `Formatters`.

## Requirements
1. **Controller** (`DriveMode` notifier):
   - Subscribes to the position stream only while the screen is open (cancel
     in `ref.onDispose`).
   - **Throttle:** process at most one update every ~5 s, and query the repo
     with a slightly larger radius (e.g. 0.5 mi) only when the user has moved
     > 100 m since the last query. Filter to ≤ 0.25 mi locally.
   - Tracks `inRange` (sorted by distance) and `seenIds`. When an id enters
     range for the first time this session, fire `Haptics.proximityAlert()`
     (if enabled) and mark it "new" for ~10 s.
2. **Screen** (dark-first, high contrast, minimal):
   - Big header: "Driving · 2 nearby" + live dot; an *End* button (48px+,
     bottom-right).
   - Large cards (one per property, ~50% screen height for the nearest):
     stage badge (`onImage`-style solid), **price in display size**, street
     address, distance in large type ("320 ft"), auction urgency. Newly
     in-range cards slide in with a highlight ring that fades.
   - Tap a card → property detail; long-press → save to watchlist.
   - No map (battery + glanceability). No animations beyond 200–300ms
     transitions; respect reduced motion.
3. **Permissions:** if location is denied, show an explainer with *Allow* /
   *Open Settings*; never a dead screen.
4. **Demo route:** when there's no GPS fix (simulator/emulator), offer
   "Simulate a drive" that feeds a scripted route through a dataset cluster
   (e.g. Mid City Baton Rouge) via a `LocationService` override. Useful
   for demos and tests.
5. **Empty state:** "No foreclosures within 0.25 mi. Keep driving, we'll
   buzz you." with the current street area if available.

## Acceptance criteria
- [ ] Haptic fires once per property per session, only on first entry
- [ ] Location updates are throttled (verify with logs); stream cancelled on exit
- [ ] Works with emulator location routes (see README → Emulators)
- [ ] Readable at arm's length: price ≥ 32pt, distance ≥ 24pt, AA contrast
- [ ] Respects the active stage filters and distance unit setting

## Tests
- `test/features/scan/drive_mode_controller_test.dart`: fake
  `LocationService` emitting a scripted route and an overridden repo. Assert
  `inRange` ordering, that the haptic callback (inject it) fires exactly once
  per new id, and throttling (fake async).
