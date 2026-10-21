# 03 · Watchlist

**Workstream B** · Branch: `feature/03-watchlist`

## Goal
Everything the user is tracking, with clear signals when something changed
since they last looked.

## Files
- Replace `lib/features/watchlist/presentation/watchlist_screen.dart`.
- Add `lib/features/watchlist/application/watchlist_controller.dart` that
  joins `watchlistEntriesProvider` with
  `propertyRepository.getByIds(...)` (watch `dataRevisionProvider` so it
  refreshes after background updates).
- Add `lib/features/watchlist/presentation/widgets/` (change chips, tag
  editor sheet).

## Reuse
`watchlistRepositoryProvider` (`acknowledge`, `setTags`, `remove`,
`watchLatestNotes`), `WatchlistEntry.changesSince(property)`,
`WatchlistRepository.suggestedTags`, `PropertyCard(compact: true, footer:)`,
`TagPill`, `AppFilterChip`, `AppSegmentedControl`, `EmptyState`,
`SkeletonList`.

## Requirements
1. **Segmented control** at the top: *Saved (n)* | *Searches (n)*. The
   *Searches* segment renders Workstream C's `SavedSearchesList` (show an
   `EmptyState` until it lands).
2. **Saved list:** compact `PropertyCard`s, most recently saved first, hero
   scope `'watchlist'`. Footer contains:
   - **Status-change chips** from `changesSince`:
     - stage changed → "Now bank-owned" / "Now at auction" / "Sold / removed"
       in that stage's color
     - auction date changed → "Auction date moved" (+ new date)
     - price changed → "Price dropped $12K" / "Price up $5K"
   - **Tags** as `TagPill`s
   - **Latest note** preview (1 line, secondary text)
3. Opening a property with changes calls `acknowledge(property)`, which
   clears its chips. Also add a "Mark all as seen" overflow action.
4. **Tag editor** (long-press or ⋯ menu → "Edit tags"): bottom sheet with
   suggested tags as `AppFilterChip`s plus a "custom tag" field → `setTags`.
5. **Filter by tag:** chip row above the list (only tags in use).
6. **Remove:** swipe to delete with an *Undo* snackbar (re-`save`).
7. A badge on the Watchlist nav icon with the count of entries that have
   changes (expose a provider; wire it in `AppShell`).

## States
- Empty: "No saved properties yet", with *Open the map*.
- Loading: skeletons. Offline: show what's cached? The repo is remote, so show
  `OfflineState`, but **keep tags/notes visible** if you cache the last
  successful property list in memory.

## Acceptance criteria
- [ ] Save on detail/search → appears here instantly; remove → disappears
- [ ] Trigger a change (Settings → "Run alert check now" from task 04, or call
      `simulateActivity()` in a debug button) → "Auction date moved" / "Now
      bank-owned" chips appear; opening the property clears them
- [ ] Tags and notes persist across restarts
- [ ] Nav badge count matches changed entries

## Tests
- `test/features/watchlist/watchlist_screen_test.dart`: override
  `appDatabaseProvider` with `AppDatabase(NativeDatabase.memory())` (see
  `test/core/database/local_repositories_test.dart`), save a fixture,
  change its stage in the repo override → shows "Now bank-owned".
