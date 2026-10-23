import 'dart:async';

import 'package:flutter/services.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/services/location_service.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/geo.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/app_chips.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/property_card.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../property/domain/property.dart';
import '../../property/data/property_providers.dart';
import '../../settings/application/settings_controller.dart';
import '../application/active_filter.dart';
import '../application/search_controller.dart';
import '../domain/property_filter.dart';
import 'filter_sheet.dart';
import 'save_search_sheet.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.focusOnOpen = false});

  /// The Scan search pill requests focus; tapping the tab does not.
  final bool focusOnOpen;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _text = TextEditingController(
    text: ref.read(searchQueryProvider),
  );
  final FocusNode _searchFocus = FocusNode();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    if (widget.focusOnOpen) _focusSearch();
  }

  @override
  void didUpdateWidget(covariant SearchScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusOnOpen && !oldWidget.focusOnOpen) _focusSearch();
  }

  void _focusSearch() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _text.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) ref.read(searchQueryProvider.notifier).set(value);
    });
  }

  void _setQuery(String value) {
    _debounce?.cancel();
    _text.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    ref.read(searchQueryProvider.notifier).set(value);
    setState(() {});
  }

  Future<void> _openFilters() async {
    final updated = await showFilterSheet(
      context,
      ref.read(activePropertyFilterProvider),
    );
    if (updated != null) {
      ref.read(activePropertyFilterProvider.notifier).set(updated);
    }
  }

  Future<void> _toggleSave(Property property) async {
    final saved = await ref.read(watchlistRepositoryProvider).toggle(property);
    if (saved) Haptics.success();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(searchQueryProvider, (_, next) {
      if (next != _text.text.trim()) {
        _text.value = TextEditingValue(
          text: next,
          selection: TextSelection.collapsed(offset: next.length),
        );
      }
    });
    final palette = context.palette;
    final filter = ref.watch(activePropertyFilterProvider);
    final query = ref.watch(searchQueryProvider);
    final results = ref.watch(searchResultsProvider);
    final location = ref.watch(lastKnownLocationProvider);
    final unit = ref.watch(settingsProvider).distanceUnit;
    final chips = filter.describe();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: palette.isDark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: palette.background,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.gutter,
                  AppSpacing.lg,
                  AppSpacing.gutter,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Search',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    if (hudDataMode) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Real HUD FHA bank-owned listings. Nationwide coverage is limited and refreshed periodically; prices are not supplied.',
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: palette.textSecondary),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    TextField(
                      controller: _text,
                      focusNode: _searchFocus,
                      textInputAction: TextInputAction.search,
                      onChanged: _onQueryChanged,
                      decoration: InputDecoration(
                        hintText: 'Address, city, ZIP, county',
                        prefixIcon: const Icon(AppIcons.search),
                        suffixIcon: _text.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'Clear search',
                                icon: const Icon(AppIcons.close),
                                onPressed: () => _setQuery(''),
                              ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _openFilters,
                          icon: const Icon(AppIcons.filters),
                          label: Text(
                            hudDataMode
                                ? 'Data limits'
                                : filter.activeCount == 0
                                ? 'Filters'
                                : 'Filters (${filter.activeCount})',
                          ),
                        ),
                        if (!hudDataMode)
                          PopupMenuButton<SortOption>(
                            tooltip: 'Sort results',
                            initialValue: filter.sort,
                            onSelected: (sort) => ref
                                .read(activePropertyFilterProvider.notifier)
                                .set(filter.copyWith(sort: sort)),
                            itemBuilder: (_) => [
                              for (final sort in SortOption.values)
                                PopupMenuItem(
                                  value: sort,
                                  child: Text(sort.label),
                                ),
                            ],
                            child: const Padding(
                              padding: EdgeInsets.all(AppSpacing.sm),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(AppIcons.sort),
                                  SizedBox(width: AppSpacing.sm),
                                  Text('Sort'),
                                ],
                              ),
                            ),
                          ),
                        IconButton(
                          tooltip: 'Save search',
                          icon: const Icon(AppIcons.saveSearch),
                          onPressed: () => showSaveSearchSheet(
                            context,
                            filter: filter.copyWith(query: _text.text.trim()),
                          ),
                        ),
                      ],
                    ),
                    if (chips.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      SizedBox(
                        height: 52,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: chips.length + 1,
                          separatorBuilder: (_, _) =>
                              const SizedBox(width: AppSpacing.sm),
                          itemBuilder: (context, index) {
                            if (index == chips.length) {
                              return TextButton(
                                onPressed: () => ref
                                    .read(activePropertyFilterProvider.notifier)
                                    .reset(),
                                child: const Text('Clear all'),
                              );
                            }
                            final chip = chips[index];
                            return RemovableChip(
                              label: chip.label,
                              color: chip.stage == null
                                  ? null
                                  : palette.stageForeground(chip.stage!),
                              onRemove: () => ref
                                  .read(activePropertyFilterProvider.notifier)
                                  .set(chip.remove()),
                            );
                          },
                        ),
                      ),
                    ],
                    if (query.isEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      SizedBox(
                        height: 42,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            for (final pick
                                in (hudDataMode
                                    ? const [
                                        'Chicago',
                                        'Atlanta',
                                        'Houston',
                                        'Birmingham',
                                      ]
                                    : const [
                                        'Baton Rouge',
                                        'Houston',
                                        'Atlanta',
                                        '70808',
                                        '77002',
                                        '30303',
                                      ]))
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: AppSpacing.sm,
                                ),
                                child: ActionChip(
                                  label: Text(pick),
                                  onPressed: () => _setQuery(pick),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: results.when(
                  loading: () => const SkeletonList(compact: false),
                  error: (error, _) => ErrorState(
                    error: error,
                    onRetry: () => ref.invalidate(searchResultsProvider),
                  ),
                  data: (properties) =>
                      _results(properties, filter, location, unit),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _results(
    List<Property> properties,
    PropertyFilter filter,
    GeoPoint? location,
    DistanceUnit unit,
  ) {
    if (properties.isEmpty) {
      return EmptyState(
        title: 'No matches',
        message: filter.hasCriteria
            ? 'Try removing a filter or searching another area.'
            : 'Try a city, ZIP, county, or street address.',
        actionLabel: filter.hasCriteria ? 'Clear filters' : null,
        onAction: filter.hasCriteria
            ? () => ref.read(activePropertyFilterProvider.notifier).reset()
            : null,
      );
    }

    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.sm,
        AppSpacing.gutter,
        AppSpacing.xxl,
      ),
      itemCount: properties.length + 1,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Row(
            children: [
              Expanded(
                child: Text(
                  '${properties.length} results · ${filter.sort.label}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          );
        }
        final property = properties[index - 1];
        final saved = ref.watch(isSavedProvider(property.id)).value ?? false;
        final heroTag = propertyHeroTag('search', property.id);
        return PropertyCard(
          property: property,
          heroTag: heroTag,
          distanceMiles: location == null
              ? null
              : Geo.distanceMiles(location, property.location),
          unit: unit,
          isSaved: saved,
          onToggleSave: () => _toggleSave(property),
          onTap: () =>
              context.push(Routes.property(property.id), extra: heroTag),
        );
      },
    );
  }
}
