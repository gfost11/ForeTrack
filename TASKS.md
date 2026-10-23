# ForeTrack task list

This checklist tracks the class deliverables. The live team checklist is
[GitHub Issue #8](https://github.com/gfost11/ForeTrack/issues/8). Feature
details and acceptance criteria are in [docs/tasks](docs/tasks); current
implementation status is in the [README](README.md).

## Class deliverables

- [x] Git repository with the Flutter phone app.
- [x] Documented task list and feature acceptance criteria.
- [x] Automated GitHub Actions build: analyze, tests, web build, Android APK
  build, and server smoke test.
- [x] Server component: local HTTP API over synthetic property data
  (`dart run tool/serve.dart`).
- [x] Merge the integrated app from PR #7 into `main`.
- [ ] Obtain another workstream's approval and merge the integrated submission PR into `main`.
- [ ] Record and submit the demo video (student owner).
- [ ] Confirm the team roster satisfies the four-student requirement.

## Feature tasks

- [x] Map scanner with radius filtering and a sample-area fallback.
- [x] Search, filters, sorting, and property details.
- [x] Watchlist, saved searches, and foreground alerts.
- [x] Drive Mode and a simulated drive for demos.
- [x] Onboarding, settings, and light/dark themes.
- [x] Local persistence, sample data, and automated tests.

## Future production work

- [ ] Expand beyond the limited HUD REO feed with a licensed or county data source.
- [ ] Add a platform background scheduler for alerts while the app is closed.
- [ ] Configure production signing and deployment.
