# 06 · Onboarding & Settings

**Workstream C** · Branch: `feature/06-onboarding-settings`

## Goal
A 3-screen intro that earns the location permission, and a Settings screen
for preferences and the data disclaimer. The settings **state already
exists** (`settingsProvider`, persisted to SharedPreferences); this task is
UI.

## Files
- Replace `lib/features/onboarding/presentation/onboarding_screen.dart`
  (the router redirects here until `onboardingComplete` is true; finishing
  calls `settingsProvider.notifier.setOnboardingComplete(true)` and the
  router moves to `/scan` automatically).
- Replace `lib/features/settings/presentation/settings_screen.dart`.

## Reuse
`settingsProvider` (+ its setters), `locationServiceProvider`
(`checkAccess`, `requestAccess`, `openSettings`), `AppSegmentedControl`,
`AppIcons`, `StateMessage`, `Haptics`.

## Onboarding requirements
1. Three pages in a `PageView` with dots and a bottom primary button
   (*Next* → *Next* → *Get started*), plus *Skip* top-right:
   - **Scan:** "See every foreclosure around you in seconds." Illustration:
     a mini map with stage-colored pins (compose from `AppPalette.stagePin`;
     no image assets needed).
   - **Save:** "Track the ones you care about." Notes, tags, status changes.
   - **Get alerted:** "Never miss a new one." Saved searches + alerts.
2. **Location permission step** (after page 3 or as page 4): explain *why*
   in plain language ("to show foreclosures near you and alert you in Drive
   Mode; we never sell or share your location"). *Allow location* →
   `requestAccess()`; *Not now* continues anyway. Handle `deniedForever` with
   *Open Settings*.
3. **Disclaimer** visible before finishing: "Data is for informational
   purposes, may be incomplete or delayed, and should be verified with
   county records." Small text with a checkbox or "By continuing…" line.
4. Motion: page transitions 250–300ms ease-out; respect reduced motion.

## Settings requirements
Grouped list:
- **Appearance:** Theme segmented control *System / Light / Dark*
  (`AppThemeMode`); the app animates the change.
- **Units:** Distance *Miles / Kilometers*.
- **Notifications:** switches for *New matches for saved searches* and
  *Watchlist status changes*; a *Drive Mode haptics* switch. If OS
  notification permission is off, show an inline banner with *Enable*.
- **Location:** current permission status + *Manage* → `openSettings()`.
- **Data & legal:** full data-source disclaimer, "Sample data: synthetic
  properties in Baton Rouge, Houston, and Atlanta", OSM attribution link,
  app version.
- **Developer** (hide behind `kDebugMode` or a 7-tap on the version):
  *Simulate offline* (`setSimulateOffline`), *Run alert check now* (task 04),
  *Replay onboarding* (`setOnboardingComplete(false)`).

## Acceptance criteria
- [ ] Fresh install → onboarding → map in ≤ 2 taps after onboarding
- [ ] Permission denial never blocks the app; Near me shows a helpful
      snackbar afterwards (already implemented on Scan)
- [ ] Theme and unit changes apply app-wide immediately and persist
- [ ] Disclaimer appears in onboarding **and** settings
- [ ] Every row ≥ 48px, labeled for screen readers

## Tests
- `test/features/settings/settings_screen_test.dart`: with
  `SharedPreferences.setMockInitialValues({})` and a `ProviderScope`
  overriding `sharedPreferencesProvider`, selecting *Light* updates
  `settingsProvider.themeMode` and persists; toggling units changes a
  `PropertyCard` distance label (km).
- `test/features/onboarding/onboarding_screen_test.dart`: *Skip* or *Get
  started* sets `onboardingComplete`; fake `LocationService` records
  `requestAccess` on *Allow location*.
