# ForeTrack

Find, track, and analyze foreclosure properties. A mobile-first Flutter app
(iOS + Android): **see every foreclosure around you in seconds, and never miss
a new one.**

> **Data disclaimer:** ForeTrack ships with *synthetic sample data*. All
> lenders, trustees, case numbers, and addresses are fictional. Real data shown
> in the app is for informational purposes only, may be incomplete or delayed,
> and should be verified with county records.

### Real HUD data mode (limited coverage)

For an Android build that loads **real** FHA bank-owned homes from HUD's public
[REO feature layer](https://services.arcgis.com/VTyQ9soqVukalItT/arcgis/rest/services/SF_REO/FeatureServer/0), run:

```powershell
flutter run -d emulator-5554 --dart-define=FORETRACK_DATA_SOURCE=hud
```

Or build an APK with `flutter build apk --release
--dart-define=FORETRACK_DATA_SOURCE=hud`. Search works nationwide; try Chicago,
Atlanta, or Houston. Scan uses the map's current location, so a zero count
means there are no **HUD REO records in that radius**, not that there are no
foreclosures. The HUD mode never mixes sample and real records. Property
details link to the [original dataset](https://hudgis-hud.opendata.arcgis.com/datasets/HUD::fha-single-family-reo-properties-for-sale)
and show the source update date.

This is a periodically updated HUD snapshot, not real-time listings or all
foreclosures. It covers only geocoded FHA REO homes; pre-foreclosures, local
sheriff auctions, and non-FHA bank-owned homes are outside its scope. HUD does
not provide asking prices, valuations, beds, or baths in this layer, so the app
marks the price unavailable and hides the deal calculator for these records.
Availability and location accuracy must be checked at the source. Run
`dart run tool/smoke_hud.dart` to check the public feed when connected.

---

## Project status

The [class deliverables and task checklist](TASKS.md) tracks the remaining
submission work in the repo. [GitHub Issue #8](https://github.com/gfost11/ForeTrack/issues/8)
is the team's live checklist.

| Area | Status | Owner | Spec |
|---|---|---|---|
| Design system + core widgets | ✅ Done | Foundation | [docs/COMPONENTS.md](docs/COMPONENTS.md) |
| Models, filter engine, repositories, mock data | ✅ Done | Foundation | below |
| Local database (watchlist, notes, saved searches) | ✅ Done | Foundation | below |
| Map Scanner (home) | ✅ Done | Foundation | — |
| Property Detail + deal calculator | ✅ Implemented | Workstream A | [01](docs/tasks/01-property-detail.md) |
| Search & Filters screen | ✅ Implemented | Workstream B | [02](docs/tasks/02-search.md) |
| Watchlist | ✅ Implemented | Workstream B | [03](docs/tasks/03-watchlist.md) |
| Saved Searches & Alerts | ✅ Implemented | Workstream C | [04](docs/tasks/04-saved-searches-alerts.md) |
| Drive Mode | ✅ Implemented | Workstream A | [05](docs/tasks/05-drive-mode.md) |
| Onboarding & Settings | ✅ Implemented | Workstream C | [06](docs/tasks/06-onboarding-settings.md) |

Alerts are checked while the app is open (every two minutes and on resume)
and, on Android and iOS, by a background task while it is closed (see
[Background alerts](#background-alerts)). New matches need a data source that
changes, such as a hosted county CSV. GPS, haptics, and notification presentation need a
device or emulator for final platform verification.
With the sample data source, Settings → **Run alert check now** injects a
synthetic change for a repeatable notification demo; timed checks only read
the current data.

---

## Setup

**Requirements:** Flutter 3.47+ (stable), Dart 3.13+.

```bash
flutter pub get
flutter run                 # pick a device (see "Emulators" below)
flutter test                # 92 tests
flutter analyze             # must stay clean
```

### Local server component

The app includes a small HTTP API serving the same **synthetic** listings.
From the repo root, start it with:

```powershell
dart run tool/serve.dart
```

Check `http://127.0.0.1:8080/health` or
`http://127.0.0.1:8080/properties/search?q=Atlanta`. The server also
supports property detail, bounding-box and radius searches, saved-property
lookup, and updates since a timestamp. Run its end-to-end smoke test with
`dart run tool/smoke_server.dart`; GitHub Actions runs this on each PR.

The normal app build keeps its bundled sample data, so the class demo works
without a server. To run an Android **debug** app against the local server on
the prepared emulator, keep the server running in one terminal and use:

```powershell
flutter run -d emulator-5554 --dart-define=FORETRACK_API_URL=http://10.0.2.2:8080
```

The data source is selected at build time, first match wins:
`FORETRACK_DATA_SOURCE=hud` uses the public HUD layer, `FORETRACK_API_URL`
uses the sample-data server, `FORETRACK_CSV_URL` or `FORETRACK_CSV_ASSET`
uses a county CSV (see [Using county CSV data](#using-county-csv-data)), and a
build without any of them uses bundled sample data. The HUD mode does not use
this server.

Android's debug manifest allows local cleartext HTTP for this demo. A
production deployment should use HTTPS and a hosted data service.

### Thursday class demo (Android)

On a machine with Flutter and the Android SDK installed, run from the repo root:

```powershell
flutter doctor
flutter pub get
flutter devices
flutter run -d <android-device-id>
```

For an installable debug APK, run `flutter build apk --debug` and copy
`build/app/outputs/flutter-apk/app-debug.apk` to an Android device. With a
device connected by USB, `adb install -r build/app/outputs/flutter-apk/app-debug.apk`
installs it. The APK is a debug build for class testing, not a Play Store
release. For a smaller class APK, run `flutter build apk --release` and install
`build/app/outputs/flutter-apk/app-release.apk`; without a release key (see
[Android release signing](#android-release-signing)) it is signed with the
debug key and is not a Play Store release. Run `flutter build web` for a web build in `build/web` (web cannot
exercise Android location, haptics, or notifications).

The PR's **Flutter checks** workflow also builds the Android APK and an
unsigned iOS release build, so teammates can verify both on GitHub Actions
(the iOS job runs on a macOS runner). Actions artifact storage is currently
full, so the APK is not attached to the run; build from the PR branch with the
command above to get an installable copy.

Demo path: skip onboarding, open **Scan** for sample map properties (if your
current location has no sample results, expand the sheet and tap **Explore
sample area in Baton Rouge**). Open **Search** and filter/sort a result, open
its **Property Detail**, save it to **Watchlist**, save a Scan area as a
search, and open **Drive Mode**. Grant location when Android asks;
**Simulate a drive** works without a real trip. To demonstrate a guaranteed
new-match notification, save an unfiltered Search with alerts on, allow
notifications, then tap **Settings → Run alert check now**. The properties
are synthetic sample data, which only change when you tap **Run alert check
now**, so closed-app alerts have nothing new to report with them.

On Windows, if Flutter requests Developer Mode for desktop plugin symlinks
while you only need Android, run `flutter config --no-enable-windows-desktop`
and then rerun `flutter pub get`. Use a normal `flutter run` or
`flutter build apk --debug` for the first Android build so Flutter generates
the Android plugin registrant. Re-enable Windows builds later with
`flutter config --enable-windows-desktop`.

### Android release signing

The app ID is `com.gfost11.foretrack` on Android and iOS. Release builds are
signed with an upload key when `android/key.properties` exists; otherwise they
fall back to the debug key so CI and demos still build. Both the properties
file and keystores are git-ignored. Never commit them, and back the keystore
up: Play Store updates must be signed with the same key.

```bash
keytool -genkey -v -keystore ~/foretrack-upload.jks -keyalg RSA \
  -keysize 2048 -validity 10000 -alias upload
```

Create `android/key.properties`:

```properties
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=/absolute/path/to/foretrack-upload.jks
```

Then `flutter build appbundle --release --dart-define=MAPTILER_KEY=...` gives
the `.aab` to upload to Google Play.

### Background alerts

`lib/features/search/application/background_alerts.dart` registers a periodic
[`workmanager`](https://pub.dev/packages/workmanager) task at startup that runs
the same `AlertChecker` as the app, then exits.

- **Android:** about every 30 minutes on a network connection. The OS may
  batch or delay it, especially in battery saver or Doze.
- **iOS:** a `BGAppRefreshTask` (`com.gfost11.foretrack.alertCheck`, listed in
  `Info.plist`). iOS decides when it runs based on how often the app is used,
  and never after the user force-quits the app. To trigger it in the
  simulator, pause the app in Xcode and run
  `e -l objc -- (void)[[BGTaskScheduler sharedScheduler] _simulateLaunchForTaskWithIdentifier:@"com.gfost11.foretrack.alertCheck"]`.

The background task and the app share the database (drift
`shareAcrossIsolates`) and the last watchlist check time (shared preferences),
so a change is reported once whichever side sees it first.

### Code generation

Riverpod providers, freezed models, JSON, and the drift database are generated.
**Generated files (`*.g.dart`, `*.freezed.dart`) are committed**, so a fresh
clone runs without extra steps. After you change an annotated file, regenerate
and commit the output with your change:

```bash
dart run build_runner build --delete-conflicting-outputs
# or keep it running while you work:
dart run build_runner watch --delete-conflicting-outputs
```

If two branches conflict in a generated file, don't hand-merge it: take either
side, rerun `build_runner`, and commit the result.

### Emulators

**Android (Windows/macOS/Linux)**
1. Install [Android Studio](https://developer.android.com/studio).
2. Android Studio → *More Actions* → **SDK Manager**:
   - *SDK Platforms*: latest Android (API 35+)
   - *SDK Tools*: **Android SDK Command-line Tools**, **Android Emulator**,
     **Android SDK Platform-Tools**
3. *More Actions* → **Virtual Device Manager** → *Create device* → Pixel 8 →
   a system image with **Google APIs** (needed for location) → Finish.
4. Point Flutter at the SDK (only if `flutter doctor` can't find it) and accept
   licenses:
   ```powershell
   flutter config --android-sdk "$env:LOCALAPPDATA\Android\Sdk"   # Windows PowerShell
   flutter doctor --android-licenses
   ```
5. Run it:
   ```powershell
   flutter emulators                    # list
   flutter emulators --launch YOUR_DEVICE_ID
   flutter run
   ```
6. **Fake a location** for the map and Drive Mode: emulator `⋯` (Extended
   controls) → *Location*. Search "Baton Rouge, LA", set the point, and for
   Drive Mode load a route and press play.

On Windows, enable hardware acceleration if the emulator is slow: *Windows
Features* → **Windows Hypervisor Platform**.

**Troubleshooting: antivirus HTTPS scanning (Norton, Avast, AVG, Kaspersky...).**
These products re-sign HTTPS traffic with their own root certificate. Symptoms:
Gradle fails with `PKIX path building failed`, and on the emulator the map is
blank while the log shows `CERTIFICATE_VERIFY_FAILED` for tiles.
- *Best fix:* turn off the antivirus's HTTPS / encrypted-connection scanning
  (in Norton: Web Shield settings → HTTPS scanning), or exclude
  `java.exe` and `qemu-system-x86_64.exe`.
- *Gradle-only workaround:* copy the JDK's `lib/security/cacerts`, add the
  antivirus root with `keytool -importcert`, and point Gradle at it in your
  **user** `~/.gradle/gradle.properties` (never the repo):
  `systemProp.javax.net.ssl.trustStore=...` and
  `systemProp.javax.net.ssl.trustStorePassword=changeit`.
- Android apps don't trust user-installed CAs, so map tiles on the emulator
  need the antivirus setting changed. Real phones are unaffected.

### Map tiles

The Scan map uses [MapTiler](https://www.maptiler.com/) tiles (light and dark
styles). Create a free MapTiler key and pass it at build time; never commit it:

```bash
flutter run --dart-define=MAPTILER_KEY=your_key
flutter build apk --release --dart-define=MAPTILER_KEY=your_key
```

Without a key the app falls back to the public OpenStreetMap servers. That's
fine for development, but their
[usage policy](https://operations.osmfoundation.org/policies/tiles) doesn't
allow app traffic at scale, so release builds should always pass a key. The
tile source lives in `lib/core/config/map_tiles.dart`.

**iOS (macOS only):** install Xcode, run `open -a Simulator`, then
`flutter run`. Fake location via *Features → Location* (try *City Run* for
Drive Mode).

**Windows desktop target:** plugins need symlink support. Turn on
*Settings → System → For developers → Developer Mode*.

---

## Architecture

```
lib/
  main.dart / app.dart        # bootstrap, MaterialApp.router, theming
  core/
    theme/                    # tokens, AppPalette (ThemeExtension), AppTheme
    widgets/                  # reusable components (see docs/COMPONENTS.md)
    routing/                  # go_router + bottom-nav shell
    database/                 # drift AppDatabase + providers
    services/                 # LocationService (geolocator wrapper)
    utils/                    # formatters, geo math, haptics
    errors.dart
  features/
    property/   data/ domain/ presentation/
    scan/       application/ presentation/
    search/     application/ data/ domain/ presentation/
    watchlist/  data/ domain/ presentation/
    settings/   application/ presentation/
    onboarding/ presentation/
```

- **State:** Riverpod 3 with code generation (`@riverpod`). Notifiers live in
  `application/`; screens are `ConsumerWidget`s.
- **Navigation:** go_router with a `StatefulShellRoute` (Scan, Search,
  Watchlist, Settings keep their state). `/property/:id` and `/drive` push
  full-screen over the shell. Onboarding is a redirect.
- **Models:** freezed + json_serializable (`Property`, `PropertyFilter`,
  `SavedSearch`, `WatchlistEntry`...).
- **Data flow:** screens → providers → `PropertyRepository` (remote) and the
  drift repositories (local). `PropertyFilterEngine` is the single source of
  truth for filtering and sorting. The mock repo, saved-search alerts, and
  tests all use it.
- **UI library:** Flutter 3.47 moved Material out of the SDK. Import
  `package:material_ui/material_ui.dart`, **not** `package:flutter/material.dart`.
- **Icons:** Lucide only, via `AppIcons` (`core/widgets/app_icons.dart`).
  Don't import icon packages in feature code.

### Data layer

`PropertyRepository` (`features/property/data/property_repository.dart`):

| Method | Used by |
|---|---|
| `searchByBounds(bounds, filter)` | Scan "Scan this area" |
| `searchByRadius(center, miles, filter)` | Scan radius / Near me, Drive Mode, saved-search alerts |
| `searchByQuery(query, filter)` | Search |
| `getById(id)` / `getByIds(ids)` | Detail, Watchlist |
| `getUpdatesSince(time)` | Watchlist status sync, alerts |

`MockPropertyRepository` serves `assets/data/properties.json`: 150 synthetic
properties in Baton Rouge, Houston, and Atlanta. Regenerate them with
`python tool/generate_mock_data.py assets/data/properties.json`. Dates are
shifted forward in whole weeks at load, so auctions stay upcoming. The repo can
also simulate offline mode and "market activity" (new filings, postponed
auctions, REO conversions) for testing alerts.

### Using county CSV data

`CsvPropertyRepository` loads a county foreclosure export instead of the
sample data. Point it at a hosted file (fetched again every 15 minutes, so new
filings trigger alerts) or a CSV bundled under `assets/data/`:

```bash
flutter run --dart-define=FORETRACK_CSV_URL=https://example.com/foreclosures.csv
flutter run --dart-define=FORETRACK_CSV_ASSET=assets/data/sample_county.csv
```

`assets/data/sample_county.csv` is a fictional template showing the format.
Headers are matched loosely, so most county exports work as-is or with a
renamed column or two:

| Field | Accepted headers (any case/spacing) |
|---|---|
| Required | `address`/`street`, `city`, `state`, `zip`, `latitude`, `longitude` |
| A price (one required) | `market value`/`estimated value`, `list price`, `minimum bid`/`opening bid` |
| Stage | `status` (e.g. *Lis Pendens*, *Sheriff Sale*, *REO*); otherwise inferred from the dates |
| Dates | `filing date`, `sale date`/`auction date`, `reo date`, `last updated` (ISO or `M/D/YYYY`) |
| Optional | `id`, `parcel`/`apn`, `case number`, `county`/`parish`, `beds`, `baths`, `sqft`, `year built`, `property type`, `plaintiff`/`lender`, `trustee`, `photo url` (pipe-separated) |

Rows that can't be imported (missing address, coordinates, or price) are
skipped and logged with their line number rather than failing the whole file.
County exports usually lack coordinates; geocode the addresses once before
importing.

### Plugging in a paid data provider

Everything above the repository is provider-agnostic. To switch:

1. **Implement** `PropertyRepository`: adapt `ApiPropertyRepository` (dio).
   If the vendor's JSON differs from `Property`, add a DTO + mapper in
   `features/property/data/` and change `_parse`. Map network failures to `OfflineException` and
   others to `AppException` so the UI shows the right state.
2. **Swap it in** at the composition root,
   `propertyRepositoryProvider` in `features/property/data/property_providers.dart`:
   ```dart
   @Riverpod(keepAlive: true)
   PropertyRepository propertyRepository(Ref ref) =>
       ApiPropertyRepository.withBaseUrl(
         const String.fromEnvironment('FORETRACK_API_URL'),
         apiKey: const String.fromEnvironment('FORETRACK_API_KEY'),
       );
   ```
   Pass secrets with `--dart-define`; never commit keys.
3. **Real alerts** need `getUpdatesSince` backed by the provider; the
   background task already calls it (see
   [Background alerts](#background-alerts)).
4. Run `flutter test`. The repository tests document the expected behavior.

---

## Team workflow

See [CONTRIBUTING.md](CONTRIBUTING.md) for branches, commits, PRs, and the
definition of done.
