import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/auction_urgency.dart';
import '../../../core/widgets/property_card.dart';
import '../../../core/widgets/property_image.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/stage_badge.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/widgets/timeline.dart';
import '../../watchlist/domain/watchlist_entry.dart';
import '../data/property_providers.dart';
import '../domain/property.dart';
import 'widgets/deal_calculator_card.dart';
import 'widgets/note_sheet.dart';

class PropertyDetailScreen extends ConsumerStatefulWidget {
  const PropertyDetailScreen({
    super.key,
    required this.propertyId,
    this.heroTag,
  });

  final String propertyId;
  final String? heroTag;

  @override
  ConsumerState<PropertyDetailScreen> createState() =>
      _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends ConsumerState<PropertyDetailScreen> {
  var _page = 0;
  var _showHistory = false;

  Future<void> _toggleSave(Property property) async {
    final saved = await ref.read(watchlistRepositoryProvider).toggle(property);
    if (saved) Haptics.success();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(saved ? 'Saved to Watchlist' : 'Removed from Watchlist'),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _addNote() async {
    final text = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const NoteSheet(),
    );
    if (!mounted) return;
    if (text != null && text.isNotEmpty) {
      await ref
          .read(watchlistRepositoryProvider)
          .addNote(widget.propertyId, text);
    }
  }

  Future<void> _share(Property property) => SharePlus.instance.share(
    ShareParams(
      text:
          '${property.address.oneLine}\n${property.stage.label} · '
          '${property.priceAvailable ? Formatters.moneyFull(property.headlinePrice) : 'Price unavailable'}\n'
          '${property.sourceUrl == null ? '' : '${property.sourceUrl}\n'}'
          'Informational only; verify with county records.',
    ),
  );

  Future<void> _directions(Property property) async {
    final coordinates = '${property.lat},${property.lng}';
    final native = defaultTargetPlatform == TargetPlatform.iOS
        ? Uri.parse('https://maps.apple.com/?daddr=$coordinates')
        : Uri.parse('google.navigation:q=$coordinates');
    if (await canLaunchUrl(native) &&
        await launchUrl(native, mode: LaunchMode.externalApplication)) {
      return;
    }
    await launchUrl(
      Uri.parse(
        'https://www.google.com/maps/dir/?api=1&destination=$coordinates',
      ),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) => ref
      .watch(propertyDetailProvider(widget.propertyId))
      .when(
        loading: () => Scaffold(
          appBar: AppBar(title: const Text('Property detail')),
          body: const SkeletonList(compact: false, count: 3),
        ),
        error: (error, _) => Scaffold(
          appBar: AppBar(title: const Text('Property detail')),
          body: ErrorState(
            error: error,
            onRetry: () =>
                ref.invalidate(propertyDetailProvider(widget.propertyId)),
          ),
        ),
        data: (property) => property == null
            ? Scaffold(
                appBar: AppBar(title: const Text('Property detail')),
                body: EmptyState(
                  title: 'This property is no longer available',
                  message: 'It may have been removed from the current data.',
                  actionLabel: 'Back',
                  onAction: () => context.pop(),
                ),
              )
            : _propertyPage(property),
      );

  Widget _propertyPage(Property property) {
    final palette = context.palette;
    final saved = ref.watch(isSavedProvider(property.id)).value ?? false;
    final photos = property.imageUrls.isEmpty
        ? <String?>[null]
        : property.imageUrls;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        title: const Text('Property detail'),
        actions: [
          IconButton(
            tooltip: 'Share property',
            icon: const Icon(AppIcons.share),
            onPressed: () => _share(property),
          ),
        ],
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 240,
            child: Stack(
              children: [
                PageView.builder(
                  itemCount: photos.length,
                  onPageChanged: (page) => setState(() => _page = page),
                  itemBuilder: (context, index) {
                    final image = PropertyImage(
                      url: photos[index],
                      stage: property.stage,
                      seed: property.id.hashCode,
                    );
                    return index == 0
                        ? Hero(
                            tag:
                                widget.heroTag ??
                                propertyHeroTag('detail', property.id),
                            child: image,
                          )
                        : image;
                  },
                ),
                if (photos.length > 1)
                  Positioned(
                    bottom: AppSpacing.md,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < photos.length; i++)
                          Container(
                            width: i == _page ? 16 : 6,
                            height: 6,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              color: i == _page ? Colors.white : Colors.white54,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StageBadge(stage: property.stage),
                const SizedBox(height: AppSpacing.md),
                Text(
                  property.address.street,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  property.address.cityLine,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: palette.textSecondary),
                ),
                Text(
                  Formatters.updatedAgo(property.lastUpdated),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: palette.textSecondary),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  property.priceAvailable
                      ? property.headlinePriceLabel
                      : 'Price',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Text(
                  property.priceAvailable
                      ? Formatters.moneyFull(property.headlinePrice)
                      : 'Unavailable',
                  style: Theme.of(context).textTheme.priceHero,
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (property.priceAvailable)
                      StatTile(
                        label: 'Est. value',
                        value: Formatters.moneyFull(property.estimatedValue),
                      ),
                    if (property.openingBid != null ||
                        property.listPrice != null)
                      StatTile(
                        label: property.listPrice != null
                            ? 'List price'
                            : 'Opening bid',
                        value: Formatters.moneyFull(
                          property.listPrice ?? property.openingBid,
                        ),
                      ),
                    if (property.estimatedEquity != null)
                      StatTile(
                        label: 'Est. equity',
                        value: Formatters.moneyFull(property.estimatedEquity),
                        caption: Formatters.percent(property.equityPercent),
                        emphasized: true,
                      ),
                  ],
                ),
                if (property.sourceName != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text('Source: ${property.sourceName}'),
                  if (property.sourceAsOf != null)
                    Text(
                      'Source updated ${Formatters.date(property.sourceAsOf!)}',
                    ),
                  if (property.sourceUrl != null)
                    TextButton(
                      onPressed: () => launchUrl(
                        Uri.parse(property.sourceUrl!),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: const Text('View original source'),
                    ),
                  Text(
                    'HUD REO inventory is a periodic snapshot. Check the source for current availability.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                if (property.upcomingAuction() case final date?) ...[
                  const SizedBox(height: AppSpacing.lg),
                  AuctionUrgency(date: date),
                ],
                const SizedBox(height: AppSpacing.xl),
                if (property.sourceName == null) ...[
                  _sectionTitle('Key dates'),
                  AppTimeline(entries: _timeline(property)),
                ] else if (property.reoDate != null) ...[
                  _sectionTitle('HUD record'),
                  Text('Date acquired: ${Formatters.date(property.reoDate!)}'),
                ],
                if (property.statusHistory.isNotEmpty) ...[
                  TextButton(
                    onPressed: () =>
                        setState(() => _showHistory = !_showHistory),
                    child: Text(
                      _showHistory
                          ? 'Hide status history'
                          : 'Show status history',
                    ),
                  ),
                  if (_showHistory)
                    for (final event in [
                      ...property.statusHistory,
                    ]..sort((a, b) => b.date.compareTo(a.date)))
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(event.title),
                        subtitle: Text(Formatters.date(event.date)),
                      ),
                ],
                const SizedBox(height: AppSpacing.xl),
                _sectionTitle('Property facts'),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (property.sourceName == null || property.beds > 0)
                      _fact(AppIcons.bed, 'Beds', '${property.beds}'),
                    if (property.sourceName == null || property.baths > 0)
                      _fact(AppIcons.bath, 'Baths', '${property.baths}'),
                    _fact(
                      AppIcons.sqft,
                      'Sq ft',
                      Formatters.number(property.sqft),
                    ),
                    _fact(
                      AppIcons.lot,
                      'Lot',
                      property.lotSize == null
                          ? '—'
                          : property.lotSize! >= 43560
                          ? '${(property.lotSize! / 43560).toStringAsFixed(2)} ac'
                          : '${Formatters.number(property.lotSize)} sq ft',
                    ),
                    _fact(
                      AppIcons.yearBuilt,
                      'Year',
                      property.yearBuilt?.toString() ?? '—',
                    ),
                    _fact(
                      AppIcons.propertyType,
                      'Type',
                      property.propertyType.label,
                    ),
                    _fact(AppIcons.apn, 'APN', property.apn ?? '—'),
                  ],
                ),
                if ([
                  property.lender,
                  property.trustee,
                  property.caseNumber,
                ].any((v) => v != null)) ...[
                  const SizedBox(height: AppSpacing.xl),
                  _sectionTitle('Legal information'),
                  if (property.lender != null)
                    ListTile(
                      title: const Text('Lender'),
                      subtitle: Text(property.lender!),
                    ),
                  if (property.trustee != null)
                    ListTile(
                      title: const Text('Trustee'),
                      subtitle: Text(property.trustee!),
                    ),
                  if (property.caseNumber != null)
                    ListTile(
                      title: const Text('Case number'),
                      subtitle: Text(property.caseNumber!),
                    ),
                ],
                const SizedBox(height: AppSpacing.xl),
                _sectionTitle('Notes'),
                _notes(),
                const SizedBox(height: AppSpacing.xl),
                if (property.priceAvailable)
                  DealCalculatorCard(property: property),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Informational only; may be incomplete or delayed. Verify with county records.',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: palette.textSecondary),
                ),
                const SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              _action(
                saved ? AppIcons.saved : AppIcons.save,
                saved ? 'Saved' : 'Save',
                () => _toggleSave(property),
              ),
              _action(AppIcons.note, 'Note', _addNote),
              _action(AppIcons.share, 'Share', () => _share(property)),
              _action(
                AppIcons.directions,
                'Directions',
                () => _directions(property),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: Text(title, style: Theme.of(context).textTheme.titleLarge),
  );

  Widget _fact(IconData icon, String label, String value) => SizedBox(
    width: 145,
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, size: 20),
      title: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(label),
    ),
  );

  Widget _action(IconData icon, String label, VoidCallback onPressed) =>
      Expanded(
        child: TextButton(
          onPressed: onPressed,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20),
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      );

  Widget _notes() => ref
      .watch(propertyNotesProvider(widget.propertyId))
      .when(
        loading: () => const LinearProgressIndicator(),
        error: (_, _) => const Text('Notes could not be loaded.'),
        data: (items) => items.isEmpty
            ? const Text('No notes yet.')
            : Column(children: [for (final note in items) _noteTile(note)]),
      );

  Widget _noteTile(PropertyNote note) => Dismissible(
    key: ValueKey(note.id),
    direction: DismissDirection.endToStart,
    background: Container(
      alignment: Alignment.centerRight,
      color: context.palette.danger,
      padding: const EdgeInsets.only(right: AppSpacing.lg),
      child: const Icon(AppIcons.delete),
    ),
    confirmDismiss: (_) async {
      await ref.read(watchlistRepositoryProvider).deleteNote(note.id);
      return false;
    },
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(note.body),
      subtitle: Text(Formatters.date(note.createdAt)),
    ),
  );

  List<TimelineEntry> _timeline(Property property) {
    final dates = [
      property.defaultDate,
      property.auctionDate,
      property.reoDate,
    ];
    final titles = ['Default notice', 'Auction', 'Bank-owned (REO)'];
    final now = DateTime.now();
    var current = -1;
    for (var i = 0; i < dates.length; i++) {
      if (dates[i] != null && !dates[i]!.isAfter(now)) current = i;
    }
    return [
      for (var i = 0; i < dates.length; i++)
        TimelineEntry(
          title: titles[i],
          date: dates[i] == null
              ? 'Not yet scheduled'
              : Formatters.date(dates[i]),
          state: dates[i] == null
              ? TimelineState.unknown
              : i < current
              ? TimelineState.done
              : i == current
              ? TimelineState.current
              : TimelineState.upcoming,
        ),
    ];
  }
}
