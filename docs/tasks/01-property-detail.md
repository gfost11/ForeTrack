# 01 · Property Detail

**Workstream A** · Branch: `feature/01-property-detail` · Build this first:
every list in the app opens it.

## Goal
One screen that answers "is this a deal, and what happens next?" Price and
equity up top, the foreclosure timeline, facts, legal info, and a quick deal
calculator. Primary actions sit in a bottom bar.

## Files
- Replace `lib/features/property/presentation/property_detail_screen.dart`
  (keep the constructor: `propertyId`, `heroTag`).
- Add widgets under `lib/features/property/presentation/widgets/`
  (e.g. `image_carousel.dart`, `deal_calculator_card.dart`, `note_sheet.dart`).
- Route already exists: `/property/:id`, `extra` = hero tag.

## Reuse
`propertyDetailProvider(id)`, `isSavedProvider(id)`, `propertyNotesProvider(id)`,
`watchlistRepositoryProvider`, `DealCalculator` + `DealInputs.suggestedFor`,
`StageBadge(onImage:)`, `StatTile`, `AppTimeline`, `AuctionUrgency`,
`PropertyImage`, `TagPill`, `SkeletonBox`/`Shimmer`, `ErrorState`,
`EmptyState`, `Formatters.moneyFull`, `Haptics.success`.

## Requirements
1. **Hero image carousel.** `PageView` over `imageUrls` with page dots. With
   no images, show one `PropertyPlaceholder`. Wrap the first page in
   `Hero(tag: heroTag ?? propertyHeroTag('detail', id))` so the card →
   detail animation works.
2. **Header:** stage badge, street (headline), city line,
   `Formatters.updatedAgo(lastUpdated)`.
3. **Price block:** `headlinePrice` with `textTheme.priceHero` and
   `moneyFull`, labeled by `headlinePriceLabel`. Below it, a row of `StatTile`s:
   Est. value, Opening bid / List price (whichever applies), Est. equity
   (`$` + `%`, `emphasized`).
4. **Auction urgency** pill when `upcomingAuction()` is set (coral < 7 days).
5. **Key dates timeline:** Default notice → Auction → REO via `AppTimeline`.
   Past = done, next upcoming = current, missing = unknown ("Not yet
   scheduled"). Below it, a collapsible "Status history" listing
   `statusHistory` newest first.
6. **Facts grid:** beds, baths, sqft, lot size (sqft; show acres if ≥ 1 ac),
   year built, property type, APN. Use `AppIcons` fact icons; show `—` when
   missing.
7. **Legal:** lender, trustee, case number. Hide the section when all three
   are null.
8. **Quick actions** in a bottom bar (safe-area aware, 48px+ targets):
   - **Save** toggles `watchlistRepository.toggle(property)`. Filled icon when
     saved, `Haptics.success()`, snackbar "Saved to Watchlist" with *View*.
   - **Add note** opens a bottom sheet with a multiline field →
     `addNote`. Existing notes list on the page with swipe-to-delete.
   - **Share** uses `SharePlus.instance.share(ShareParams(text: ...))` with
     address, stage, price, and the disclaimer line.
   - **Directions** uses `url_launcher`: iOS
     `https://maps.apple.com/?daddr=lat,lng`, Android
     `google.navigation:q=lat,lng`, falling back to
     `https://www.google.com/maps/dir/?api=1&destination=lat,lng`.
9. **Deal calculator card:** three currency fields (purchase price, repair
   estimate, ARV) prefilled from `DealInputs.suggestedFor`. Live results:
   estimated profit (accent if > 0, `palette.danger` if < 0), ROI %, and the
   70%-rule max offer. Numeric keyboard; reformat with thousands separators
   on blur.
10. **Footer:** data disclaimer text ("Informational only; may be incomplete
    or delayed. Verify with county records.").

## States
- Loading: skeleton matching the layout (image block + lines), not a spinner.
- Not found (`null`): `EmptyState` "This property is no longer available"
  with *Back*.
- Error/offline: `ErrorState` with retry → `ref.invalidate(propertyDetailProvider(id))`.

## Acceptance criteria
- [ ] Hero animation from Scan sheet, Scan preview, Search, and Watchlist cards
- [ ] Full money format everywhere on this screen (`$245,000`)
- [ ] "Last updated" visible
- [ ] Save state stays in sync with the Watchlist tab (stream-backed)
- [ ] Notes persist across app restarts
- [ ] Calculator updates live, handles empty/zero input without crashing
- [ ] Directions opens native maps on both platforms
- [ ] Dark + light, 1.3× text scale without overflow, screen-reader pass

## Tests
- `test/features/property/deal_calculator_card_test.dart`: prefill values,
  editing purchase price updates profit/ROI, negative profit styling.
- `test/features/property/property_detail_screen_test.dart`: with a
  `ProviderScope` override returning a fixture (`buildProperty`), shows
  price, timeline titles, facts; null → not-found state.
