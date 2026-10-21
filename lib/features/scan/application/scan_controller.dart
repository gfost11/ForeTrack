import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/utils/geo.dart';
import '../../property/data/property_providers.dart';
import '../../property/domain/property.dart';
import '../../search/application/active_filter.dart';

part 'scan_controller.freezed.dart';
part 'scan_controller.g.dart';

/// Default map center when location is unavailable (Baton Rouge, LA).
const kDefaultCenter = GeoPoint(lat: 30.4300, lng: -91.1200);

/// Discrete radius stops for the slider (miles).
const kRadiusStops = [0.5, 1.0, 2.0, 3.0, 5.0, 10.0, 15.0, 25.0];

enum ScanStatus { idle, loading, ready, failure }

@freezed
sealed class ScanArea with _$ScanArea {
  const ScanArea._();

  const factory ScanArea.radius({
    required GeoPoint center,
    required double radiusMiles,
  }) = RadiusArea;

  const factory ScanArea.bounds({required GeoBounds bounds}) = BoundsArea;

  GeoPoint get center => switch (this) {
    RadiusArea(:final center) => center,
    BoundsArea(:final bounds) => bounds.center,
  };
}

@freezed
abstract class ScanState with _$ScanState {
  const ScanState._();

  const factory ScanState({
    @Default(ScanStatus.idle) ScanStatus status,
    @Default(<Property>[]) List<Property> results,
    ScanArea? area,
    @Default(5.0) double radiusMiles,
    Object? error,

    /// Increments on each completed scan; drives the pin drop animation.
    @Default(0) int generation,
    String? selectedId,
  }) = _ScanState;

  Property? get selected =>
      results.where((p) => p.id == selectedId).firstOrNull;
}

@Riverpod(keepAlive: true)
class ScanController extends _$ScanController {
  int _request = 0;

  @override
  ScanState build() {
    ref.listen(activePropertyFilterProvider, (_, _) => rescan());
    ref.listen(dataRevisionProvider, (_, _) => rescan(silent: true));
    return const ScanState();
  }

  Future<void> scanRadius(GeoPoint center, {double? radiusMiles}) {
    final r = radiusMiles ?? state.radiusMiles;
    return _run(ScanArea.radius(center: center, radiusMiles: r));
  }

  Future<void> scanBounds(GeoBounds bounds) =>
      _run(ScanArea.bounds(bounds: bounds));

  Future<void> rescan({bool silent = false}) async {
    final area = state.area;
    if (area != null) await _run(area, silent: silent);
  }

  void setRadius(double miles) => state = state.copyWith(radiusMiles: miles);

  void select(String? id) => state = state.copyWith(selectedId: id);

  Future<void> _run(ScanArea area, {bool silent = false}) async {
    final request = ++_request;
    final radius = area is RadiusArea ? area.radiusMiles : state.radiusMiles;
    state = state.copyWith(
      area: area,
      radiusMiles: radius,
      status: silent ? state.status : ScanStatus.loading,
      error: null,
      selectedId: silent ? state.selectedId : null,
    );

    final repo = ref.read(propertyRepositoryProvider);
    final filter = ref.read(activePropertyFilterProvider);
    try {
      final results = await switch (area) {
        RadiusArea(:final center, :final radiusMiles) => repo.searchByRadius(
          center,
          radiusMiles,
          filter: filter,
        ),
        BoundsArea(:final bounds) => repo.searchByBounds(
          bounds,
          filter: filter,
        ),
      };
      if (request != _request || !ref.mounted) return;
      state = state.copyWith(
        status: ScanStatus.ready,
        results: results,
        generation: silent ? state.generation : state.generation + 1,
        selectedId: results.any((p) => p.id == state.selectedId)
            ? state.selectedId
            : null,
      );
    } catch (e) {
      if (request != _request || !ref.mounted) return;
      state = state.copyWith(status: ScanStatus.failure, error: e);
    }
  }
}
