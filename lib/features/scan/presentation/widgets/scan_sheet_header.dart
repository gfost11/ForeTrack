import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/haptics.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../property/domain/property_stage.dart';
import '../../../property/data/property_providers.dart';
import '../../../search/domain/property_filter.dart';
import '../../application/scan_controller.dart';

/// Peek content of the scan sheet: result count, radius slider, and stage
/// legend chips that double as quick stage filters.
class ScanSheetHeader extends StatefulWidget {
  const ScanSheetHeader({
    super.key,
    required this.state,
    required this.filter,
    required this.unit,
    required this.onRadiusChanged,
    required this.onToggleStage,
    this.trailing,
  });

  final ScanState state;
  final PropertyFilter filter;
  final DistanceUnit unit;
  final ValueChanged<double> onRadiusChanged;
  final ValueChanged<PropertyStage> onToggleStage;

  /// Optional action (e.g. "Save this area").
  final Widget? trailing;

  @override
  State<ScanSheetHeader> createState() => _ScanSheetHeaderState();
}

class _ScanSheetHeaderState extends State<ScanSheetHeader> {
  /// Slider position while dragging (index into [kRadiusStops]).
  double? _dragIndex;

  int get _currentIndex {
    final r = widget.state.radiusMiles;
    var best = 0;
    for (var i = 0; i < kRadiusStops.length; i++) {
      if ((kRadiusStops[i] - r).abs() < (kRadiusStops[best] - r).abs()) {
        best = i;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final s = widget.state;
    final loading =
        s.status == ScanStatus.loading || s.status == ScanStatus.idle;
    final count = s.results.length;
    final index = _dragIndex ?? _currentIndex.toDouble();
    final radius = kRadiusStops[index.round()];

    final subtitle = switch (s.area) {
      RadiusArea(:final radiusMiles) =>
        'within ${Formatters.radius(radiusMiles, widget.unit)}',
      BoundsArea() => 'in this map area',
      null => 'nearby',
    };

    final stageCounts = <PropertyStage, int>{
      for (final st in PropertyStage.active) st: 0,
    };
    for (final prop in s.results) {
      stageCounts.update(prop.stage, (v) => v + 1, ifAbsent: () => 1);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedSwitcher(
                        duration: AppMotion.fast,
                        child: Text(
                          loading
                              ? 'Scanning…'
                              : s.status == ScanStatus.failure
                              ? 'Scan failed'
                              : hudDataMode
                              ? '$count HUD REO ${count == 1 ? 'home' : 'homes'}'
                              : '$count ${count == 1 ? 'foreclosure' : 'foreclosures'}',
                          key: ValueKey('${s.status}-$count'),
                          style: t.titleLarge!.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(subtitle, style: t.bodySmall),
                    ],
                  ),
                ),
              ),
              ?widget.trailing,
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(AppIcons.scanArea, size: 16, color: p.textSecondary),
              Expanded(
                child: Semantics(
                  label: 'Scan radius',
                  value: Formatters.radius(radius, widget.unit),
                  child: Slider(
                    value: index,
                    min: 0,
                    max: (kRadiusStops.length - 1).toDouble(),
                    divisions: kRadiusStops.length - 1,
                    label: Formatters.radius(radius, widget.unit),
                    onChanged: (v) {
                      if (v.round() != index.round()) Haptics.selection();
                      setState(() => _dragIndex = v);
                    },
                    onChangeEnd: (v) {
                      setState(() => _dragIndex = null);
                      widget.onRadiusChanged(kRadiusStops[v.round()]);
                    },
                  ),
                ),
              ),
              SizedBox(
                width: 56,
                child: Text(
                  Formatters.radius(radius, widget.unit),
                  textAlign: TextAlign.right,
                  style: t.labelLarge!.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final st
                    in (hudDataMode
                        ? const [PropertyStage.bankOwned]
                        : PropertyStage.active)) ...[
                  _LegendChip(
                    stage: st,
                    count: loading ? null : stageCounts[st] ?? 0,
                    selected: widget.filter.stages.contains(st),
                    onTap: () => widget.onToggleStage(st),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({
    required this.stage,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final PropertyStage stage;
  final int? count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final color = p.stagePin(stage);

    return Semantics(
      button: true,
      selected: selected,
      label:
          '${stage.label}${count == null ? '' : ', $count'}. '
          '${selected ? 'Showing only this stage' : 'Tap to filter'}',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: AppRadius.chipAll,
        onTap: () {
          Haptics.selection();
          onTap();
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: kMinTapTarget),
          child: Center(
            widthFactor: 1,
            child: AnimatedContainer(
              duration: AppMotion.fast,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: selected ? p.stageBackground(stage) : p.elevated,
                borderRadius: AppRadius.chipAll,
                border: Border.all(
                  color: selected ? color : p.border,
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    stage.shortLabel,
                    style: t.labelMedium!.copyWith(color: p.textPrimary),
                  ),
                  if (count != null) ...[
                    const SizedBox(width: 6),
                    Text(
                      '$count',
                      style: t.labelMedium!.copyWith(
                        color: p.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
