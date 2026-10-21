# Component catalog

Everything in `lib/core/` is ready to use. Build screens from these before
writing anything new. If you add a reusable widget, put it in
`lib/core/widgets/` and document it here.

```dart
import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_palette.dart';   // context.palette
import '../../../core/theme/app_theme.dart';     // textTheme.priceHero etc.
import '../../../core/theme/tokens.dart';        // AppSpacing, AppRadius, AppMotion
```

## Design tokens

| Token | Values |
|---|---|
| `AppSpacing` | `xs 4 · sm 8 · md 12 · lg 16 · xl 24 · xxl 32 · gutter 20` |
| `AppRadius` | `chip 12 · card 18 · sheet 24` (+ `chipAll`, `cardAll`, `sheetTop`) |
| `AppMotion` | `fast 200ms · medium 250ms · slow 300ms · curve easeOutCubic` |
| `kMinTapTarget` | `48` |

### Colors: `context.palette`

`background`, `surface`, `elevated`, `border`, `textPrimary`, `textSecondary`,
`accent`, `onAccent`, `accentSoft`, `danger`, `shadow` (light mode only),
`isDark`.

Stage colors (same everywhere):

```dart
palette.stagePin(stage)         // exact brand color, for pins and dots
palette.stageForeground(stage)  // contrast-safe text/icon color
palette.stageBackground(stage)  // tinted chip/badge background
```

### Type

The theme's `TextTheme` uses Inter with **tabular figures on every style**.
Extras from `AppTextStyles`:

```dart
Theme.of(context).textTheme.priceHero  // big detail-screen price
Theme.of(context).textTheme.priceCard  // bold card price
Theme.of(context).textTheme.overline   // UPPERCASE micro label
```

## Widgets

### `PropertyCard`: `core/widgets/property_card.dart`
Full (image on top) or compact (row) summary. Handles stage badge, compact
price + label, equity %, address, distance, beds/baths/sqft, auction urgency,
"Updated Xh ago", and one screen-reader label.

```dart
PropertyCard(
  property: p,
  compact: true,                                   // row layout for dense lists
  distanceMiles: Geo.distanceMiles(origin, p.location),
  unit: ref.watch(settingsProvider).distanceUnit,
  heroTag: propertyHeroTag('search', p.id),        // unique per list!
  isSaved: saved,
  onToggleSave: () => ...,                         // optional bookmark button
  footer: Wrap(children: [TagPill(label: 'Drive by')]), // optional
  onTap: () => context.push('/property/${p.id}',
      extra: propertyHeroTag('search', p.id)),
)
```
> Hero tags must be unique on screen. Use a different `scope` per list
> (`'scan'`, `'scan-preview'`, `'search'`, `'watchlist'`...).

### `StageBadge`
```dart
StageBadge(stage: p.stage)                 // tinted pill with dot
StageBadge(stage: p.stage, compact: true)  // "REO", "Pre-FC"
StageBadge(stage: p.stage, onImage: true)  // solid, for use over photos
```

### `AuctionUrgency`
"Auction in 6 days", turning coral + bold under 7 days
(`isAuctionUrgent(date)` is exported too).
```dart
AuctionUrgency(date: p.auctionDate!, dense: true)
```

### `StatTile`
```dart
StatTile(label: 'Est. equity', value: Formatters.moneyFull(e),
    caption: '32% of value', emphasized: true, icon: AppIcons.trendUp)
```

### `AppTimeline`
```dart
AppTimeline(entries: [
  TimelineEntry(title: 'Default notice', date: 'Jul 20, 2026',
      state: TimelineState.done, color: palette.stagePin(PropertyStage.preForeclosure)),
  TimelineEntry(title: 'Auction', date: 'Oct 28, 2026',
      state: TimelineState.current, trailing: AuctionUrgency(date: d, dense: true)),
  TimelineEntry(title: 'REO', state: TimelineState.unknown),  // "Not yet scheduled"
])
```

### Chips: `app_chips.dart`
```dart
AppFilterChip(label: 'Auction', selected: on, onSelected: (v) => ...,
    color: palette.stagePin(PropertyStage.auction))   // or icon: AppIcons.check
RemovableChip(label: chip.label, onRemove: () => setFilter(chip.remove()))
TagPill(label: 'Call trustee', icon: AppIcons.tag)
```
Active filter chips come straight from the model:
`for (final c in filter.describe()) RemovableChip(label: c.label, color: c.stage == null ? null : palette.stagePin(c.stage!), onRemove: () => set(c.remove()))`.

### `AppSegmentedControl<T>`
```dart
AppSegmentedControl<int>(
  segments: const [Segment(0, 'Saved'), Segment(1, 'Searches')],
  selected: tab, onChanged: (v) => setState(() => tab = v))
```

### `DraggableResultsSheet`
Map-style peek → full list. Give it a `DraggableScrollableController`, a peek
`header`, and `slivers`. (Used by the Scan screen.)

### Loading, empty, error, offline: `skeleton.dart`, `state_views.dart`
```dart
const SkeletonList(count: 5, compact: true)          // shimmering card list
const PropertyCardSkeleton()                         // single card
EmptyState(title: 'No saved properties yet',
    message: 'Tap the bookmark on any property to track it here.',
    actionLabel: 'Open the map', onAction: () => context.go('/scan'))
ErrorState(error: e, onRetry: () => ref.invalidate(provider))  // auto-detects OfflineException
OfflineState(onRetry: ...)
```
Typical pattern with an `AsyncValue`:
```dart
switch (ref.watch(someProvider)) {
  AsyncData(:final value) when value.isEmpty => EmptyState(...),
  AsyncData(:final value) => ListView(...),
  AsyncError(:final error) => ErrorState(error: error, onRetry: ...),
  _ => const SkeletonList(),
}
```

### `PropertyImage` / `PropertyPlaceholder`
Network image with a stage-tinted illustrated fallback (never a blank box).
```dart
PropertyImage(url: p.imageUrls.firstOrNull, stage: p.stage, seed: p.id.hashCode)
```

### `Pressable`
Subtle press-down scale for custom tappable surfaces.

### `FeaturePlaceholder`
Temporary stand-in for unbuilt screens. Remove it when your screen lands.

## Utilities

| Helper | Example |
|---|---|
| `Formatters.moneyCompact` | `$245K`, `$1.25M` (cards) |
| `Formatters.moneyFull` | `$245,000` (detail) |
| `Formatters.relativeDays` / `daysUntil` | `in 6 days`, `3 days ago` |
| `Formatters.updatedAgo` | `Updated 2h ago` |
| `Formatters.distance(miles, unit)` | `0.4 mi`, `850 ft`, `12 km` |
| `Formatters.date` / `shortDate` | `Oct 26, 2026` / `Oct 26` |
| `Geo.distanceMiles(a, b)` | haversine miles |
| `GeoBounds.around(center, miles)` | bounding box for a radius |
| `Haptics.selection/light/success/proximityAlert` | fire-and-forget haptics |
| `AppIcons.*` | the only icon source |

## Providers you'll use

| Provider | Gives you |
|---|---|
| `propertyRepositoryProvider` | `PropertyRepository` |
| `propertyDetailProvider(id)` | `Future<Property?>` (refetches on data changes) |
| `dataRevisionProvider` | bump with `.notifier.bump()` after background refresh |
| `activePropertyFilterProvider` | shared filter for Scan + Search |
| `settingsProvider` | theme, units, alert toggles, onboarding, simulate offline |
| `locationServiceProvider`, `lastKnownLocationProvider` | location |
| `watchlistRepositoryProvider` | save/remove/toggle/acknowledge/tags/notes |
| `watchlistEntriesProvider`, `isSavedProvider(id)`, `propertyNotesProvider(id)` | live streams |
| `savedSearchRepositoryProvider`, `savedSearchesProvider` | saved searches |
| `scanControllerProvider` | current scan results/area |
