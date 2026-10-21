# 02 · Search & Filters

**Workstream B** · Branch: `feature/02-search`

## Goal
Find properties by address, city, ZIP, or county, then narrow and sort them.
The filter sheet is **already built**; this task is the Search tab.

## Files
- Replace `lib/features/search/presentation/search_screen.dart`.
- Add `lib/features/search/application/search_controller.dart` (name the
  class `SearchQuery` or `SearchResults`; `SearchController` clashes with
  Material).

## Reuse
`propertyRepositoryProvider.searchByQuery`, `activePropertyFilterProvider`
(shared with Scan; changing filters here also updates the map),
`showFilterSheet`, `PropertyFilter.describe()` → `RemovableChip`,
`PropertyCard` (full variant), `SkeletonList`, `EmptyState`, `ErrorState`,
`isSavedProvider` + `watchlistRepositoryProvider.toggle` for the bookmark,
`lastKnownLocationProvider` for distances.

## Requirements
1. **Search field** at the top: autofocus only when entering the tab from the
   Scan screen's search pill, clear button, and a 300ms debounce. The query
   lives in search state, not in `activePropertyFilterProvider` (its `set()`
   strips the query).
2. **Empty query:** show results for the active filters across all areas,
   plus quick-pick chips for the metros in the dataset ("Baton Rouge",
   "Houston", "Atlanta") and a few example ZIPs.
3. **Toolbar row:** Filters button with an active-count badge (opens
   `showFilterSheet`) and a Sort menu (`SortOption.values`) that updates the
   shared filter's `sort`.
4. **Active filter chips:** horizontally scrolling `RemovableChip`s from
   `filter.describe()`, with stage chips using the stage color, and a
   "Clear all" text button.
5. **Results:** count line ("42 results · Highest equity"), then a list of
   full `PropertyCard`s with the save toggle (`Haptics.success` on save).
   Hero scope `'search'`.
6. **Save search** button (bookmark-plus) next to the count. It calls Workstream
   C's save-search sheet; until that lands, keep a `// TODO(workstream-c)`.

## States
- Loading: `SkeletonList(compact: false)`.
- No results: `EmptyState` "No matches", with *Clear filters* when
  `filter.hasCriteria`, else a hint to try a city or ZIP.
- Error/offline: `ErrorState` with retry. Developer → Simulate offline in
  Settings exercises this (until Settings lands, flip it in code).

## Acceptance criteria
- [ ] Typing "70808", "houston", "dekalb", or a street name returns matches
- [ ] Removing a chip updates results immediately; filter changes also apply on
      the Scan tab
- [ ] Sort options reorder correctly
- [ ] Keyboard dismisses on scroll; results stay reachable one-handed
- [ ] Skeleton, empty, error, and offline states all reachable

## Tests
- `test/features/search/search_screen_test.dart`: with an overridden
  repository (`MockPropertyRepository` + `latency: Duration.zero` +
  `loadDatasetJson`), typing "atlanta" shows only Atlanta cards; removing a
  chip changes the result count; offline shows `OfflineState`.
