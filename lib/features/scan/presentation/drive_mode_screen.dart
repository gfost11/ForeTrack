import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/services/location_service.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/geo.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/stage_badge.dart';
import '../../property/data/property_providers.dart';
import '../../search/domain/property_filter.dart';
import '../../search/application/active_filter.dart';
import '../../settings/application/settings_controller.dart';
import '../application/drive_mode_controller.dart';
import '../application/scan_controller.dart';

class DriveModeScreen extends ConsumerStatefulWidget {
  const DriveModeScreen({super.key});

  @override
  ConsumerState<DriveModeScreen> createState() => _DriveModeScreenState();
}

class _DriveModeScreenState extends ConsumerState<DriveModeScreen> {
  late final DriveModeController _drive;
  Timer? _demoTimer;
  bool _demo = false;

  @override
  void initState() {
    super.initState();
    _drive = DriveModeController(
      location: ref.read(locationServiceProvider),
      repository: ref.read(propertyRepositoryProvider),
      filter: ref.read(activePropertyFilterProvider),
      hapticsEnabled: () => ref.read(settingsProvider).driveModeHaptics,
      onProximity: Haptics.proximityAlert,
    )..addListener(_changed);
    unawaited(_drive.start());
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  Future<void> _simulate() async {
    try {
      final samples = hudDataMode
          ? await ref
                .read(propertyRepositoryProvider)
                .searchByQuery('Chicago', filter: const PropertyFilter())
          : await ref
                .read(propertyRepositoryProvider)
                .searchByRadius(
                  kDefaultCenter,
                  10,
                  filter: const PropertyFilter(),
                );
      if (!mounted) return;
      if (samples.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No properties available for a simulated drive.'),
          ),
        );
        return;
      }
      setState(() => _demo = true);
      var index = 0;
      Future<void> advance() async {
        if (!mounted) return;
        final target = samples[index++ % samples.length];
        await _drive.processPosition(
          GeoPoint(lat: target.lat, lng: target.lng),
          force: true,
          filterOverride: const PropertyFilter(),
        );
      }

      await advance();
      _demoTimer?.cancel();
      _demoTimer = Timer.periodic(
        const Duration(seconds: 6),
        (_) => unawaited(advance()),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }

  @override
  void dispose() {
    _demoTimer?.cancel();
    _drive.removeListener(_changed);
    _drive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final unit = ref.watch(settingsProvider).distanceUnit;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Icon(AppIcons.driveActive, color: p.accent),
            const SizedBox(width: 12),
            Expanded(child: Text('Driving · ${_drive.inRange.length} nearby')),
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: _drive.running || _demo ? p.accent : p.textSecondary,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _body(p, unit)),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  if (!_demo)
                    TextButton.icon(
                      onPressed: _simulate,
                      icon: const Icon(AppIcons.scanArea),
                      label: const Text(
                        hudDataMode
                            ? 'Simulate near HUD home'
                            : 'Simulate a drive',
                      ),
                    ),
                  const Spacer(),
                  SizedBox(
                    height: 48,
                    child: FilledButton.icon(
                      onPressed: () => context.pop(),
                      icon: const Icon(AppIcons.close),
                      label: const Text('End'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(AppPalette p, DistanceUnit unit) {
    if (_drive.access != LocationAccess.granted && !_demo) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(AppIcons.nearMe, size: 52, color: p.accent),
              const SizedBox(height: 16),
              Text(
                'Drive Mode needs your location',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                hudDataMode
                    ? 'Allow location to find HUD REO homes as you move. You can also simulate a nearby HUD home.'
                    : 'Allow location to find foreclosures as you move. You can also try a simulated drive.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: _drive.start,
                  child: const Text('Allow location'),
                ),
              ),
              if (_drive.access == LocationAccess.deniedForever)
                SizedBox(
                  height: 48,
                  child: TextButton(
                    onPressed: _drive.openSettings,
                    child: const Text('Open Settings'),
                  ),
                ),
            ],
          ),
        ),
      );
    }
    if (_drive.error != null) {
      return Center(
        child: Text('Could not update nearby properties: ${_drive.error}'),
      );
    }
    if (_drive.inRange.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            hudDataMode
                ? "No HUD REO homes within 0.25 mi. Keep driving, we'll buzz you."
                : "No foreclosures within 0.25 mi. Keep driving, we'll buzz you.",
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: _drive.inRange.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final nearby = _drive.inRange[index];
        final property = nearby.property;
        final distance =
            nearby.distanceMiles < 0.1 && unit == DistanceUnit.miles
            ? '${(nearby.distanceMiles * 5280).round()} ft'
            : Formatters.distance(nearby.distanceMiles, unit);
        return Semantics(
          button: true,
          label: '${property.address.oneLine}, $distance away',
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => context.push(Routes.property(property.id)),
            onLongPress: () async {
              await ref.read(watchlistRepositoryProvider).save(property);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Saved to watchlist')),
                );
              }
            },
            child: Container(
              constraints: BoxConstraints(minHeight: index == 0 ? 225 : 185),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: nearby.isNew ? p.accent : p.border,
                  width: nearby.isNew ? 2 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StageBadge(stage: property.stage),
                  const SizedBox(height: 12),
                  Text(
                    property.priceAvailable
                        ? Formatters.moneyFull(property.headlinePrice)
                        : 'Price unavailable',
                    style: Theme.of(context).textTheme.displaySmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  if (property.priceAvailable)
                    Text(property.headlinePriceLabel),
                  const SizedBox(height: 8),
                  Text(
                    property.address.street,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(property.address.cityLine),
                  const SizedBox(height: 12),
                  Text(
                    distance,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: p.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (property.auctionDate != null)
                    Text(
                      'Auction ${Formatters.relativeDays(property.auctionDate!)}',
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
