import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_palette.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_chips.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/segmented_control.dart';
import '../../property/domain/property_stage.dart';
import '../../property/data/property_providers.dart';
import '../domain/property_filter.dart';

/// Opens the filter sheet; resolves to the new filter, or null if dismissed.
Future<PropertyFilter?> showFilterSheet(
  BuildContext context,
  PropertyFilter initial,
) {
  return showModalBottomSheet<PropertyFilter>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => FractionallySizedBox(
      heightFactor: hudDataMode ? 0.45 : 0.92,
      child: FilterSheet(
        initial: initial,
        onApply: (f) => Navigator.of(context).pop(f),
      ),
    ),
  );
}

/// Price stops for the range slider; the last stop means "no maximum".
const kPriceStops = <int>[
  0,
  25000,
  50000,
  75000,
  100000,
  150000,
  200000,
  250000,
  300000,
  400000,
  500000,
  750000,
  1000000,
];

enum _AuctionPreset {
  any('Any time', null),
  week('Next 7 days', 7),
  month('Next 30 days', 30),
  quarter('Next 90 days', 90),
  custom('Custom…', null);

  const _AuctionPreset(this.label, this.days);

  final String label;
  final int? days;
}

class FilterSheet extends StatefulWidget {
  const FilterSheet({
    super.key,
    required this.initial,
    required this.onApply,
    this.now,
  });

  final PropertyFilter initial;
  final ValueChanged<PropertyFilter> onApply;

  /// Override "today" (tests).
  final DateTime? now;

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late PropertyFilter _f = hudDataMode
      ? PropertyFilter(query: widget.initial.query)
      : widget.initial;
  _AuctionPreset? _preset;

  DateTime get _today {
    final n = widget.now ?? DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  void _update(PropertyFilter f) => setState(() => _f = f);

  _AuctionPreset get _activePreset {
    if (_preset != null) return _preset!;
    if (_f.auctionFrom == null && _f.auctionTo == null) {
      return _AuctionPreset.any;
    }
    for (final p in _AuctionPreset.values) {
      if (p.days != null &&
          _f.auctionFrom == _today &&
          _f.auctionTo == _today.add(Duration(days: p.days!))) {
        return p;
      }
    }
    return _AuctionPreset.custom;
  }

  Future<void> _selectPreset(_AuctionPreset preset) async {
    if (preset == _AuctionPreset.custom) {
      final range = await showDateRangePicker(
        context: context,
        firstDate: _today.subtract(const Duration(days: 365)),
        lastDate: _today.add(const Duration(days: 730)),
        initialDateRange: _f.auctionFrom != null && _f.auctionTo != null
            ? DateTimeRange(start: _f.auctionFrom!, end: _f.auctionTo!)
            : null,
        helpText: 'Auction date range',
      );
      if (range == null) return;
      setState(() {
        _preset = _AuctionPreset.custom;
        _f = _f.copyWith(auctionFrom: range.start, auctionTo: range.end);
      });
      return;
    }
    setState(() {
      _preset = preset;
      _f = preset.days == null
          ? _f.copyWith(auctionFrom: null, auctionTo: null)
          : _f.copyWith(
              auctionFrom: _today,
              auctionTo: _today.add(Duration(days: preset.days!)),
            );
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  hudDataMode ? 'HUD data limits' : 'Filters',
                  style: t.headlineSmall,
                ),
              ),
              TextButton(
                key: const Key('filter-reset'),
                onPressed: () {
                  setState(() {
                    _preset = null;
                    _f = PropertyFilter(sort: _f.sort);
                  });
                },
                child: const Text('Reset'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              if (hudDataMode)
                const Text(
                  'HUD provides addresses and locations for bank-owned homes. '
                  'Search by address, city, state, or ZIP. Price, beds, baths, '
                  'auction dates, and equity are unavailable in this feed.',
                ),
              if (!hudDataMode) ...[
                _Section(
                  title: 'Stage',
                  child: Wrap(
                    spacing: 8,
                    children: [
                      for (final s in PropertyStage.values)
                        AppFilterChip(
                          key: Key('stage-${s.name}'),
                          label: s.label,
                          color: p.stagePin(s),
                          selected: _f.stages.contains(s),
                          onSelected: (on) => _update(
                            _f.copyWith(
                              stages: on
                                  ? {..._f.stages, s}
                                  : ({..._f.stages}..remove(s)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Price',
                  trailing: _priceLabel(),
                  child: _PriceRange(
                    minPrice: _f.minPrice,
                    maxPrice: _f.maxPrice,
                    onChanged: (min, max) =>
                        _update(_f.copyWith(minPrice: min, maxPrice: max)),
                  ),
                ),
                _Section(
                  title: 'Bedrooms',
                  child: AppSegmentedControl<int?>(
                    segments: const [
                      Segment(null, 'Any'),
                      Segment(1, '1+'),
                      Segment(2, '2+'),
                      Segment(3, '3+'),
                      Segment(4, '4+'),
                      Segment(5, '5+'),
                    ],
                    selected: _f.minBeds,
                    onChanged: (v) => _update(_f.copyWith(minBeds: v)),
                  ),
                ),
                _Section(
                  title: 'Bathrooms',
                  child: AppSegmentedControl<double?>(
                    segments: const [
                      Segment(null, 'Any'),
                      Segment(1.0, '1+'),
                      Segment(1.5, '1.5+'),
                      Segment(2.0, '2+'),
                      Segment(3.0, '3+'),
                    ],
                    selected: _f.minBaths,
                    onChanged: (v) => _update(_f.copyWith(minBaths: v)),
                  ),
                ),
                _Section(
                  title: 'Property type',
                  child: Wrap(
                    spacing: 8,
                    children: [
                      for (final type in PropertyType.values)
                        AppFilterChip(
                          label: type.label,
                          selected: _f.propertyTypes.contains(type),
                          onSelected: (on) => _update(
                            _f.copyWith(
                              propertyTypes: on
                                  ? {..._f.propertyTypes, type}
                                  : ({..._f.propertyTypes}..remove(type)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Auction date',
                  trailing: _f.auctionFrom != null || _f.auctionTo != null
                      ? '${Formatters.shortDate(_f.auctionFrom)} – ${Formatters.shortDate(_f.auctionTo)}'
                      : null,
                  child: Wrap(
                    spacing: 8,
                    children: [
                      for (final preset in _AuctionPreset.values)
                        AppFilterChip(
                          label: preset.label,
                          icon: preset == _AuctionPreset.custom
                              ? AppIcons.calendar
                              : null,
                          selected: _activePreset == preset,
                          onSelected: (_) => _selectPreset(preset),
                        ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Estimated equity',
                  trailing: _f.minEquityPercent == null
                      ? 'Any'
                      : '${_f.minEquityPercent!.round()}%+',
                  child: Slider(
                    key: const Key('equity-slider'),
                    value: _f.minEquityPercent ?? 0,
                    min: 0,
                    max: 60,
                    divisions: 12,
                    label: _f.minEquityPercent == null
                        ? 'Any'
                        : '${_f.minEquityPercent!.round()}%+',
                    semanticFormatterCallback: (v) =>
                        v == 0 ? 'Any equity' : 'At least ${v.round()} percent',
                    onChanged: (v) => _update(
                      _f.copyWith(minEquityPercent: v == 0 ? null : v),
                    ),
                  ),
                ),
                _Section(
                  title: 'Sort by',
                  child: Wrap(
                    spacing: 8,
                    children: [
                      for (final s in SortOption.values)
                        AppFilterChip(
                          label: s.label,
                          icon: _f.sort == s ? AppIcons.check : null,
                          selected: _f.sort == s,
                          onSelected: (_) => _update(_f.copyWith(sort: s)),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: p.surface,
            border: Border(top: BorderSide(color: p.border)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  key: const Key('filter-apply'),
                  onPressed: () => widget.onApply(_f),
                  child: Text(
                    hudDataMode
                        ? 'Show HUD properties'
                        : _f.activeCount == 0
                        ? 'Show all properties'
                        : 'Apply ${_f.activeCount} ${_f.activeCount == 1 ? 'filter' : 'filters'}',
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _priceLabel() {
    if (_f.minPrice == null && _f.maxPrice == null) return 'Any price';
    final min = _f.minPrice == null
        ? r'$0'
        : Formatters.moneyCompact(_f.minPrice);
    final max = _f.maxPrice == null
        ? 'No max'
        : Formatters.moneyCompact(_f.maxPrice);
    return '$min – $max';
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.trailing});

  final String title;
  final String? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title.toUpperCase(),
                    style: t.overline.copyWith(color: p.textSecondary),
                  ),
                ),
              ),
              if (trailing != null)
                Text(
                  trailing!,
                  style: t.labelLarge!.copyWith(fontWeight: FontWeight.w700),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _PriceRange extends StatelessWidget {
  const _PriceRange({
    required this.minPrice,
    required this.maxPrice,
    required this.onChanged,
  });

  final int? minPrice;
  final int? maxPrice;
  final void Function(int? min, int? max) onChanged;

  static int _indexOf(int? value, {required bool isMax}) {
    if (value == null) return isMax ? kPriceStops.length - 1 : 0;
    var best = 0;
    for (var i = 0; i < kPriceStops.length; i++) {
      if ((kPriceStops[i] - value).abs() < (kPriceStops[best] - value).abs()) {
        best = i;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final last = (kPriceStops.length - 1).toDouble();
    final values = RangeValues(
      _indexOf(minPrice, isMax: false).toDouble(),
      _indexOf(maxPrice, isMax: true).toDouble(),
    );
    String label(double i) =>
        i == last ? 'No max' : Formatters.moneyCompact(kPriceStops[i.round()]);

    return RangeSlider(
      values: values,
      min: 0,
      max: last,
      divisions: kPriceStops.length - 1,
      labels: RangeLabels(label(values.start), label(values.end)),
      semanticFormatterCallback: label,
      onChanged: (v) {
        final lo = v.start.round();
        final hi = v.end.round();
        onChanged(
          lo == 0 ? null : kPriceStops[lo],
          hi == kPriceStops.length - 1 ? null : kPriceStops[hi],
        );
      },
    );
  }
}
