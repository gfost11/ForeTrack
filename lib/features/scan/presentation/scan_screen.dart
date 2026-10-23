import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/map_tiles.dart';
import '../../../core/errors.dart';
import '../../../core/services/location_service.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/geo.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/property_card.dart';
import '../../../core/widgets/results_sheet.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/state_views.dart';
import '../../property/domain/property.dart';
import '../../property/data/property_providers.dart';
import '../../search/application/active_filter.dart';
import '../../search/presentation/filter_sheet.dart';
import '../../search/presentation/save_search_sheet.dart';
import '../../settings/application/settings_controller.dart';
import '../application/scan_controller.dart';
import 'widgets/map_pins.dart';
import 'widgets/scan_sheet_header.dart';

/// Height of the sheet's peek header in logical pixels.
const double _kPeekHeight = 196;

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen> {
  final _map = MapController();
  final _sheet = DraggableScrollableController();
  late final _sheetChanges = _FrameSafeListenable(_sheet);

  /// True once the user pans/zooms away from the last scanned area.
  bool _moved = false;
  bool _locating = false;

  // Cluster markers are memoized per result set so selection changes and
  // unrelated rebuilds don't force a full recluster.
  List<Property>? _markerSource;
  int _markerGeneration = -1;
  List<Marker> _markers = const [];
  final Map<String, Property> _byId = {};

  @override
  void dispose() {
    _map.dispose();
    _sheetChanges.dispose();
    _sheet.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Camera helpers

  LatLng _ll(GeoPoint p) => LatLng(p.lat, p.lng);

  EdgeInsets get _cameraPadding {
    final top = MediaQuery.paddingOf(context).top;
    return EdgeInsets.fromLTRB(28, top + 84, 28, _kPeekHeight + 24);
  }

  CameraFit _cameraFitFor(ScanArea area) {
    final b = switch (area) {
      RadiusArea(:final center, :final radiusMiles) => GeoBounds.around(
        center,
        radiusMiles,
      ),
      BoundsArea(:final bounds) => bounds,
    };
    return CameraFit.bounds(
      bounds: LatLngBounds(LatLng(b.south, b.west), LatLng(b.north, b.east)),
      padding: _cameraPadding,
    );
  }

  /// Fitting into a zero-sized map yields a degenerate camera (no tiles,
  /// everything in one cluster). On a cold start the map can report ready
  /// before layout, so wait for a real size before fitting.
  void _fitArea(ScanArea area) {
    final size = _map.camera.nonRotatedSize;
    if (size.width <= 0 ||
        size.height <= 0 ||
        size == MapCamera.kImpossibleSize) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _fitArea(area);
      });
      return;
    }
    _map.fitCamera(_cameraFitFor(area));
  }

  GeoBounds _visibleBounds() {
    final vb = _map.camera.visibleBounds;
    return GeoBounds(
      north: vb.north,
      south: vb.south,
      east: vb.east,
      west: vb.west,
    );
  }

  GeoPoint get _mapCenter {
    final c = _map.camera.center;
    return GeoPoint(lat: c.latitude, lng: c.longitude);
  }

  // ---------------------------------------------------------------------------
  // Actions

  /// The area the map opens on: the previous scan, else a radius around the
  /// user (or the default metro). Applied via `initialCameraFit`, which
  /// flutter_map defers until the map has a real size.
  late final ScanArea _initialArea =
      ref.read(scanControllerProvider).area ??
      ScanArea.radius(
        center: ref.read(lastKnownLocationProvider) ?? kDefaultCenter,
        radiusMiles: ref.read(scanControllerProvider).radiusMiles,
      );

  Future<void> _onMapReady() async {
    if (ref.read(scanControllerProvider).area != null) return;
    await ref
        .read(scanControllerProvider.notifier)
        .scanRadius(_initialArea.center);

    // If permission was already granted, quietly upgrade to the real location.
    final location = ref.read(locationServiceProvider);
    if (await location.checkAccess() == LocationAccess.granted && mounted) {
      await _locate(silent: true);
    }
  }

  Future<void> _locate({bool silent = false}) async {
    if (_locating) return;
    setState(() => _locating = true);
    try {
      final pos = await ref.read(locationServiceProvider).currentPosition();
      ref.read(lastKnownLocationProvider.notifier).update(pos);
      if (!mounted || (silent && _moved)) return;
      final radius = ref.read(scanControllerProvider).radiusMiles;
      _fitArea(ScanArea.radius(center: pos, radiusMiles: radius));
      setState(() => _moved = false);
      await ref.read(scanControllerProvider.notifier).scanRadius(pos);
    } on LocationException catch (e) {
      if (!silent && mounted) _showLocationError(e);
    } catch (_) {
      if (!silent && mounted) {
        _showLocationError(
          const LocationException('Couldn\'t get your location. Try again.'),
        );
      }
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  void _showLocationError(LocationException e) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(e.message),
          action: e.permanentlyDenied
              ? SnackBarAction(
                  label: 'Settings',
                  onPressed: () =>
                      ref.read(locationServiceProvider).openSettings(),
                )
              : null,
        ),
      );
  }

  Future<void> _scanVisibleArea() async {
    Haptics.light();
    setState(() => _moved = false);
    await ref
        .read(scanControllerProvider.notifier)
        .scanBounds(_visibleBounds());
  }

  Future<void> _applyRadius(double miles) async {
    final center = _mapCenter;
    ref.read(scanControllerProvider.notifier).setRadius(miles);
    _fitArea(ScanArea.radius(center: center, radiusMiles: miles));
    setState(() => _moved = false);
    await ref
        .read(scanControllerProvider.notifier)
        .scanRadius(center, radiusMiles: miles);
  }

  Future<void> _exploreSampleArea() async {
    ref.read(activePropertyFilterProvider.notifier).reset();
    const area = ScanArea.radius(center: kDefaultCenter, radiusMiles: 5);
    _fitArea(area);
    setState(() => _moved = false);
    await ref
        .read(scanControllerProvider.notifier)
        .scanRadius(kDefaultCenter, radiusMiles: 5);
  }

  Future<void> _openFilters() async {
    final current = ref.read(activePropertyFilterProvider);
    final result = await showFilterSheet(context, current);
    if (result != null) {
      ref.read(activePropertyFilterProvider.notifier).set(result);
    }
  }

  void _openProperty(Property p, String scope) {
    context.push('/property/${p.id}', extra: propertyHeroTag(scope, p.id));
  }

  // ---------------------------------------------------------------------------
  // Build

  List<Marker> _markersFor(ScanState s) {
    if (identical(s.results, _markerSource) &&
        s.generation == _markerGeneration) {
      return _markers;
    }
    _markerSource = s.results;
    _markerGeneration = s.generation;
    _byId
      ..clear()
      ..addEntries(s.results.map((p) => MapEntry(p.id, p)));
    _markers = [
      for (final (i, p) in s.results.indexed)
        Marker(
          key: ValueKey(p.id),
          point: _ll(p.location),
          width: kMinTapTarget,
          height: kMinTapTarget,
          child: PropertyPin(
            key: ValueKey('${s.generation}-${p.id}'),
            property: p,
            selected: false,
            index: i,
          ),
        ),
    ];
    return _markers;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final scan = ref.watch(scanControllerProvider);
    final filter = ref.watch(activePropertyFilterProvider);
    final unit = ref.watch(settingsProvider.select((s) => s.distanceUnit));
    final userLoc = ref.watch(lastKnownLocationProvider);
    final selected = scan.selected;
    final origin = userLoc ?? scan.area?.center;
    final showEmptyAction =
        scan.status == ScanStatus.ready && scan.results.isEmpty && !_moved;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: p.isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final peek = (_kPeekHeight / constraints.maxHeight).clamp(
              0.12,
              0.4,
            );
            return Stack(
              children: [
                Positioned.fill(
                  child: _buildMap(context, scan, userLoc, selected),
                ),
                _TopBar(
                  filterCount: filter.activeCount,
                  onSearch: () => context.go('/search?focus=1'),
                  onFilters: _openFilters,
                ),
                _ScanThisAreaPill(
                  visible:
                      showEmptyAction ||
                      (_moved && scan.status != ScanStatus.loading),
                  label: showEmptyAction
                      ? (hudDataMode
                            ? 'Search HUD properties'
                            : 'Explore sample properties')
                      : 'Scan this area',
                  onTap: showEmptyAction
                      ? (hudDataMode
                            ? () => context.go('/search?focus=1')
                            : _exploreSampleArea)
                      : _scanVisibleArea,
                ),
                _FloatingControls(
                  sheet: _sheet,
                  sheetChanges: _sheetChanges,
                  peekFraction: peek,
                  maxHeight: constraints.maxHeight,
                  locating: _locating,
                  onNearMe: _locate,
                  onDrive: () => context.push('/drive'),
                  preview: selected == null
                      ? null
                      : PropertyCard(
                          key: ValueKey('preview-${selected.id}'),
                          property: selected,
                          compact: true,
                          unit: unit,
                          heroTag: propertyHeroTag('scan-preview', selected.id),
                          distanceMiles: origin == null
                              ? null
                              : Geo.distanceMiles(origin, selected.location),
                          onTap: () => _openProperty(selected, 'scan-preview'),
                        ),
                ),
                DraggableResultsSheet(
                  controller: _sheet,
                  minChildSize: peek,
                  initialChildSize: peek,
                  snapSizes: const [0.55],
                  header: ScanSheetHeader(
                    state: scan,
                    filter: filter,
                    unit: unit,
                    trailing: scan.area is RadiusArea
                        ? IconButton(
                            tooltip: 'Save this area',
                            icon: const Icon(AppIcons.saveSearch),
                            onPressed: () {
                              final area = scan.area! as RadiusArea;
                              showSaveSearchSheet(
                                context,
                                filter: filter,
                                center: area.center,
                                radiusMiles: area.radiusMiles,
                              );
                            },
                          )
                        : null,
                    onRadiusChanged: _applyRadius,
                    onToggleStage: (stage) {
                      final stages = {...filter.stages};
                      if (!stages.remove(stage)) stages.add(stage);
                      ref
                          .read(activePropertyFilterProvider.notifier)
                          .set(filter.copyWith(stages: stages));
                    },
                  ),
                  slivers: _resultSlivers(scan, unit, origin),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMap(
    BuildContext context,
    ScanState scan,
    GeoPoint? userLoc,
    Property? selected,
  ) {
    final p = context.palette;
    final area = scan.area;
    final tiles = MapTiles.forTheme(dark: p.isDark);
    return FlutterMap(
      mapController: _map,
      options: MapOptions(
        initialCenter: _ll(_initialArea.center),
        initialZoom: 12,
        initialCameraFit: _cameraFitFor(_initialArea),
        minZoom: 4,
        maxZoom: 18,
        backgroundColor: p.isDark
            ? const Color(0xFF0E141C)
            : const Color(0xFFE8ECEF),
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onMapReady: _onMapReady,
        onTap: (_, _) => ref.read(scanControllerProvider.notifier).select(null),
        onPositionChanged: (camera, hasGesture) {
          if (hasGesture && !_moved) setState(() => _moved = true);
        },
      ),
      children: [
        TileLayer(
          urlTemplate: tiles.urlTemplate,
          userAgentPackageName: MapTiles.userAgentPackageName,
          retinaMode: RetinaMode.isHighDensity(context),
          maxNativeZoom: tiles.maxNativeZoom,
          tileBuilder: p.isDark && !tiles.isDarkStyle
              ? darkModeTileBuilder
              : null,
        ),
        if (area case RadiusArea(:final center, :final radiusMiles))
          CircleLayer(
            circles: [
              CircleMarker(
                point: _ll(center),
                radius: radiusMiles * 1609.344,
                useRadiusInMeter: true,
                color: p.accent.withValues(alpha: 0.07),
                borderColor: p.accent.withValues(alpha: 0.55),
                borderStrokeWidth: 1.5,
              ),
            ],
          ),
        MarkerClusterLayerWidget(
          options: MarkerClusterLayerOptions(
            markers: _markersFor(scan),
            maxClusterRadius: 56,
            size: const Size(46, 46),
            disableClusteringAtZoom: 16,
            showPolygon: false,
            padding: const EdgeInsets.all(64),
            animationsOptions: const AnimationsOptions(
              zoom: AppMotion.slow,
              fitBound: AppMotion.slow,
              centerMarker: AppMotion.medium,
              spiderfy: AppMotion.medium,
            ),
            onMarkerTap: (m) {
              final id = (m.key! as ValueKey<String>).value;
              Haptics.selection();
              ref.read(scanControllerProvider.notifier).select(id);
            },
            builder: (context, markers) => ClusterBubble(
              stages: [
                for (final m in markers)
                  if (_byId[(m.key as ValueKey<String>?)?.value]
                      case final prop?)
                    prop.stage,
              ],
            ),
          ),
        ),
        if (selected != null)
          MarkerLayer(
            markers: [
              Marker(
                point: _ll(selected.location),
                width: kMinTapTarget,
                height: kMinTapTarget,
                child: PropertyPin(
                  key: ValueKey('selected-${selected.id}'),
                  property: selected,
                  selected: true,
                  index: 0,
                ),
              ),
            ],
          ),
        if (userLoc != null)
          MarkerLayer(
            markers: [
              Marker(
                point: _ll(userLoc),
                width: 56,
                height: 56,
                child: const UserLocationDot(),
              ),
            ],
          ),
      ],
    );
  }

  List<Widget> _resultSlivers(
    ScanState scan,
    DistanceUnit unit,
    GeoPoint? origin,
  ) {
    const pad = EdgeInsets.symmetric(horizontal: AppSpacing.lg);
    switch (scan.status) {
      case ScanStatus.idle:
      case ScanStatus.loading:
        return const [
          SliverToBoxAdapter(
            child: SkeletonList(
              count: 4,
              shrinkWrap: true,
              padding: EdgeInsets.fromLTRB(16, 8, 16, 24),
            ),
          ),
        ];
      case ScanStatus.failure:
        return [
          SliverToBoxAdapter(
            child: ErrorState(
              error: scan.error ?? 'Unknown error',
              compact: true,
              onRetry: () => ref.read(scanControllerProvider.notifier).rescan(),
            ),
          ),
        ];
      case ScanStatus.ready:
        if (scan.results.isEmpty) {
          final canWiden = scan.radiusMiles < kRadiusStops.last;
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  EmptyState(
                    compact: true,
                    title: hudDataMode
                        ? 'No HUD REO listings here'
                        : 'No foreclosures here yet',
                    message: ref.read(activePropertyFilterProvider).hasCriteria
                        ? 'Nothing matches your filters in this area. Try clearing a filter or widening the radius.'
                        : 'Try widening the radius or scanning a different area.',
                    actionLabel: canWiden ? 'Widen radius' : null,
                    onAction: canWiden
                        ? () => _applyRadius(
                            kRadiusStops.firstWhere(
                              (r) => r > scan.radiusMiles,
                            ),
                          )
                        : null,
                  ),
                  TextButton(
                    onPressed: hudDataMode
                        ? () => context.go('/search?focus=1')
                        : _exploreSampleArea,
                    child: const Text(
                      hudDataMode
                          ? 'Search nationwide HUD listings'
                          : 'Explore sample area in Baton Rouge',
                    ),
                  ),
                ],
              ),
            ),
          ];
        }
        return [
          SliverPadding(
            padding: pad.copyWith(top: AppSpacing.xs, bottom: AppSpacing.xxl),
            sliver: SliverList.separated(
              itemCount: scan.results.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (context, i) {
                final prop = scan.results[i];
                return PropertyCard(
                  property: prop,
                  compact: true,
                  unit: unit,
                  heroTag: propertyHeroTag('scan', prop.id),
                  distanceMiles: origin == null
                      ? null
                      : Geo.distanceMiles(origin, prop.location),
                  onTap: () => _openProperty(prop, 'scan'),
                );
              },
            ),
          ),
        ];
    }
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.filterCount,
    required this.onSearch,
    required this.onFilters,
  });

  final int filterCount;
  final VoidCallback onSearch;
  final VoidCallback onFilters;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final decoration = BoxDecoration(
      color: p.surface.withValues(alpha: 0.96),
      borderRadius: AppRadius.chipAll,
      border: p.isDark ? Border.all(color: p.border) : null,
      boxShadow: const [
        BoxShadow(
          color: Color(0x33000000),
          blurRadius: 16,
          offset: Offset(0, 4),
        ),
      ],
    );

    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  button: true,
                  label: 'Search by address, city, ZIP or county',
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: onSearch,
                    child: Container(
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: decoration,
                      child: Row(
                        children: [
                          Icon(
                            AppIcons.search,
                            size: 20,
                            color: p.textSecondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Address, city, ZIP, county',
                              style: t.bodyLarge!.copyWith(
                                color: p.textSecondary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Semantics(
                button: true,
                label: filterCount == 0
                    ? 'Filters'
                    : 'Filters, $filterCount active',
                excludeSemantics: true,
                child: GestureDetector(
                  onTap: onFilters,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: decoration,
                    child: Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Icon(AppIcons.filters, color: p.textPrimary),
                        if (filterCount > 0)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              constraints: const BoxConstraints(minWidth: 18),
                              decoration: BoxDecoration(
                                color: p.accent,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Text(
                                '$filterCount',
                                textAlign: TextAlign.center,
                                style: t.labelSmall!.copyWith(
                                  color: p.onAccent,
                                  fontSize: 10,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScanThisAreaPill extends StatelessWidget {
  const _ScanThisAreaPill({
    required this.visible,
    required this.label,
    required this.onTap,
  });

  final bool visible;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top + 72;
    return Positioned(
      top: top,
      left: 0,
      right: 0,
      child: IgnorePointer(
        ignoring: !visible,
        child: AnimatedSlide(
          offset: visible ? Offset.zero : const Offset(0, -0.4),
          duration: AppMotion.medium,
          curve: AppMotion.curve,
          child: AnimatedOpacity(
            opacity: visible ? 1 : 0,
            duration: AppMotion.fast,
            child: Center(
              child: FilledButton.icon(
                onPressed: onTap,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, kMinTapTarget),
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  shape: const StadiumBorder(),
                  elevation: 6,
                  shadowColor: Colors.black,
                ),
                icon: const Icon(AppIcons.scanArea, size: 18),
                label: Text(label),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Near-me / Drive buttons and the selected-pin preview, riding just above
/// the sheet and fading out as it expands.
class _FloatingControls extends StatelessWidget {
  const _FloatingControls({
    required this.sheet,
    required this.sheetChanges,
    required this.peekFraction,
    required this.maxHeight,
    required this.locating,
    required this.onNearMe,
    required this.onDrive,
    required this.preview,
  });

  final DraggableScrollableController sheet;

  /// [sheet] changes, made safe to rebuild from (see [_FrameSafeListenable]).
  final Listenable sheetChanges;
  final double peekFraction;
  final double maxHeight;
  final bool locating;
  final VoidCallback onNearMe;
  final VoidCallback onDrive;
  final Widget? preview;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: sheetChanges,
      builder: (context, child) {
        final size = sheet.isAttached ? sheet.size : peekFraction;
        final bottom = size * maxHeight + AppSpacing.md;
        final fade = (1 - (size - peekFraction) / 0.2).clamp(0.0, 1.0);
        return Positioned(
          left: 16,
          right: 16,
          bottom: bottom,
          child: IgnorePointer(
            ignoring: fade < 0.5,
            child: Opacity(opacity: fade, child: child),
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _RoundButton(
            icon: AppIcons.drive,
            label: 'Start Drive Mode',
            onTap: onDrive,
          ),
          const SizedBox(height: 10),
          _RoundButton(
            icon: AppIcons.nearMe,
            label: 'Scan near me',
            onTap: onNearMe,
            busy: locating,
            accent: true,
          ),
          AnimatedSwitcher(
            duration: AppMotion.medium,
            switchInCurve: AppMotion.curve,
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, 0.25),
                  end: Offset.zero,
                ).animate(a),
                child: child,
              ),
            ),
            child: preview == null
                ? const SizedBox(width: double.infinity)
                : Padding(
                    key: preview!.key,
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: preview,
                  ),
          ),
          const _Attribution(),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.busy = false,
    this.accent = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool busy;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: Material(
          color: accent ? p.accent : p.surface,
          shape: CircleBorder(
            side: p.isDark && !accent
                ? BorderSide(color: p.border)
                : BorderSide.none,
          ),
          elevation: 6,
          shadowColor: Colors.black54,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: busy ? null : onTap,
            child: SizedBox(
              width: 52,
              height: 52,
              child: Center(
                child: busy
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: accent ? p.onAccent : p.accent,
                        ),
                      )
                    : Icon(icon, color: accent ? p.onAccent : p.textPrimary),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Attribution extends StatelessWidget {
  const _Attribution();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final tiles = MapTiles.forTheme(dark: p.isDark);
    return Align(
      alignment: Alignment.centerLeft,
      child: Semantics(
        link: true,
        label: 'Map data ${tiles.attribution.replaceAll('©', 'copyright')}',
        excludeSemantics: true,
        child: GestureDetector(
          onTap: () => launchUrl(
            Uri.parse(tiles.attributionUrl),
            mode: LaunchMode.externalApplication,
          ),
          child: Container(
            margin: const EdgeInsets.only(top: 6),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: p.surface.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              tiles.attribution,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: p.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Forwards [source] notifications, deferring any that arrive while the
/// framework is building or laying out to the end of the frame.
///
/// The sheet's controller notifies synchronously when its min size changes
/// during layout (e.g. the first real screen height on a cold start).
/// Rebuilding a listening sibling at that moment throws "markNeedsBuild()
/// called during build".
class _FrameSafeListenable extends ChangeNotifier {
  _FrameSafeListenable(this._source) {
    _source.addListener(_onSourceChanged);
  }

  final Listenable _source;
  bool _scheduled = false;
  bool _disposed = false;

  void _onSourceChanged() {
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase != SchedulerPhase.persistentCallbacks) {
      notifyListeners();
      return;
    }
    if (_scheduled) return;
    _scheduled = true;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!_disposed) notifyListeners();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _source.removeListener(_onSourceChanged);
    super.dispose();
  }
}
