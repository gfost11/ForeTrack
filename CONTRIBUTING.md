# Contributing to ForeTrack

Three feature workstreams. Developers can share a workstream; confirm the
four-student team roster for the class. This guide keeps changes coordinated.

## Workstreams

| Workstream | Tasks | Owns (folders) |
|---|---|---|
| **A** | [01 Property Detail](docs/tasks/01-property-detail.md), [05 Drive Mode](docs/tasks/05-drive-mode.md) | `features/property/presentation/`, `features/scan/presentation/drive_mode_*`, `features/scan/application/drive_*` |
| **B** | [02 Search](docs/tasks/02-search.md), [03 Watchlist](docs/tasks/03-watchlist.md) | `features/search/presentation/search_*`, `features/search/application/search_*`, `features/watchlist/presentation/` |
| **C** | [04 Saved Searches & Alerts](docs/tasks/04-saved-searches-alerts.md), [06 Onboarding & Settings](docs/tasks/06-onboarding-settings.md) | `features/search/presentation/saved_*`, `core/services/notification_*`, `features/onboarding/`, `features/settings/presentation/` |

**Shared code (`lib/core/`, domain models, repositories, `app_router.dart`)**
can be changed by anyone, but keep those changes small, in their own commit,
and call them out in the PR description. If you need a new reusable widget,
put it in `core/widgets/` and add it to [docs/COMPONENTS.md](docs/COMPONENTS.md).

### Hand-off points between workstreams

- **A ↔ B:** the detail screen's Save button and Watchlist both use
  `watchlistRepositoryProvider`; the schema is already in place.
- **B ↔ C:** the Watchlist screen has a *Saved searches* segment. **C** builds
  a self-contained `SavedSearchesList` widget; **B** drops it into the
  segmented control. Agree on the constructor early.
- **C → everyone:** `settingsProvider.distanceUnit` must be respected
  wherever a distance is shown (pass it to `PropertyCard.unit`).

## Branches

- `main` is always green. No direct pushes.
- Branch from `main`: `feature/<task>-<short-name>`, e.g.
  `feature/01-property-detail`, `fix/watchlist-badge-count`.
- Keep branches short-lived; rebase on `main` before opening a PR.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/), with a body that
explains *why*:

```
feat(property): deal calculator card with live profit and ROI

Inputs prefill from DealInputs.suggestedFor(property). Results update
on every keystroke; negative profit renders in the danger color.
```

Types: `feat`, `fix`, `refactor`, `test`, `docs`, `style`, `build`, `chore`.
Scope = feature folder (`scan`, `property`, `search`, `watchlist`, `settings`,
`core`, `data`).

Make one logical change per commit. Formatting-only changes get their own
`style:` commit.

## Pull requests

1. `dart run build_runner build --delete-conflicting-outputs` and commit
   generated files.
2. `dart format lib test`
3. `flutter analyze` → **No issues found**
4. `flutter test` → all green
5. Open a PR into `main` with: what/why, screenshots (dark **and** light),
   the task's acceptance checklist ticked, and any shared-code changes called
   out.
6. **One approval from another workstream** before merging. Squash or
   rebase-merge; no merge commits.

## Definition of done

- Every acceptance criterion in the task doc is met.
- Designed **loading (skeleton), empty, error, and offline** states, never a
  blank screen.
- Works in **dark and light** mode; uses `context.palette`, never hard-coded
  colors (stage colors via `palette.stagePin/stageForeground`).
- Money: `Formatters.moneyCompact` on cards, `moneyFull` on detail.
- Accessibility: 48px tap targets, semantic labels on icons/pins, no
  overflow at 1.3× text scale.
- Motion: 200–300ms with `AppMotion.curve`; respects
  `MediaQuery.disableAnimationsOf`.
- Primary actions in the bottom half of the screen.
- Tests listed in the task doc are written and passing.
- The `FeaturePlaceholder` for the screen is removed.

## Style rules

- Import Material from `package:material_ui/material_ui.dart`.
- Icons only from `AppIcons`.
- Spacing/radii/durations from `AppSpacing`, `AppRadius`, `AppMotion`.
- Haptics via `Haptics.*` (`core/utils/haptics.dart`).
- Screens never talk to drift or dio directly; go through providers.
