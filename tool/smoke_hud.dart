import 'dart:io';

import 'package:foretrackp1/features/property/data/hud_reo_property_repository.dart';

/// Run manually with `dart run tool/smoke_hud.dart` when checking the live HUD
/// service. This intentionally stays out of CI because it needs the network.
Future<void> main() async {
  final repository = HudReoPropertyRepository();
  final all = await repository.searchByQuery('');
  if (all.isEmpty) throw StateError('HUD returned no usable REO listings');
  if (all.any((p) => p.priceAvailable || p.sourceUrl == null)) {
    throw StateError('HUD provenance or missing-price mapping failed');
  }
  final first = all.first;
  if ((await repository.getById(first.id))?.id != first.id) {
    throw StateError('HUD detail lookup failed');
  }
  final nearby = await repository.searchByRadius(first.location, 1);
  if (!nearby.any((p) => p.id == first.id)) {
    throw StateError('HUD map lookup failed');
  }
  stdout.writeln(
    'HUD smoke test passed: ${all.length} real REO records; '
    'source as of ${first.sourceAsOf?.toIso8601String() ?? 'unknown'}',
  );
}
