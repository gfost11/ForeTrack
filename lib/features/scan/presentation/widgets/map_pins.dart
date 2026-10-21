import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../../property/domain/property.dart';
import '../../../property/domain/property_stage.dart';

/// Stage-colored map pin. Drops in (with a little overshoot) when created,
/// staggered by [index], so a completed scan visibly "lands" on the map.
class PropertyPin extends StatelessWidget {
  const PropertyPin({
    super.key,
    required this.property,
    required this.selected,
    required this.index,
  });

  final Property property;
  final bool selected;
  final int index;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final color = p.stagePin(property.stage);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final delay = math.min(index * 18, 360);
    final total = 320 + delay;
    final size = selected ? 30.0 : 20.0;

    final dot = AnimatedContainer(
      duration: AppMotion.fast,
      curve: AppMotion.curve,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? Colors.white : p.background,
          width: selected ? 3 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: (selected ? color : Colors.black).withValues(alpha: 0.45),
            blurRadius: selected ? 14 : 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      label:
          '${property.stage.label}, ${property.address.street}, '
          '${Formatters.moneyCompact(property.headlinePrice)}',
      excludeSemantics: true,
      child: reduceMotion
          ? Center(child: dot)
          : TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: Duration(milliseconds: total),
              curve: Interval(delay / total, 1, curve: Curves.easeOutBack),
              builder: (context, t, child) => Opacity(
                opacity: t.clamp(0, 1),
                child: Transform.translate(
                  offset: Offset(0, (1 - t) * -18),
                  child: child,
                ),
              ),
              child: Center(child: dot),
            ),
    );
  }
}

/// Cluster bubble with a donut ring showing the stage mix inside it.
class ClusterBubble extends StatelessWidget {
  const ClusterBubble({super.key, required this.stages});

  final List<PropertyStage> stages;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final counts = <PropertyStage, int>{};
    for (final s in stages) {
      counts[s] = (counts[s] ?? 0) + 1;
    }
    final summary = counts.entries
        .map((e) => '${e.value} ${e.key.shortLabel}')
        .join(', ');

    return Semantics(
      button: true,
      label: 'Cluster of ${stages.length} properties: $summary. Tap to zoom in.',
      excludeSemantics: true,
      child: CustomPaint(
        painter: _DonutPainter(
          counts: counts,
          palette: p,
          track: p.isDark ? p.elevated : Colors.white,
        ),
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: p.isDark ? p.surface : Colors.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '${stages.length}',
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                fontWeight: FontWeight.w800,
                color: p.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter({
    required this.counts,
    required this.palette,
    required this.track,
  });

  final Map<PropertyStage, int> counts;
  final AppPalette palette;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final total = counts.values.fold<int>(0, (a, b) => a + b);
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawCircle(center, radius, Paint()..color = track);
    if (total == 0) return;

    final rect = Rect.fromCircle(center: center, radius: radius - 2.5);
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.butt;
    var start = -math.pi / 2;
    for (final stage in PropertyStage.values) {
      final c = counts[stage];
      if (c == null) continue;
      final sweep = 2 * math.pi * c / total;
      canvas.drawArc(
        rect,
        start,
        sweep,
        false,
        stroke..color = palette.stagePin(stage),
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) =>
      old.track != track || !_mapEquals(old.counts, counts);

  static bool _mapEquals(Map<PropertyStage, int> a, Map<PropertyStage, int> b) =>
      a.length == b.length && a.entries.every((e) => b[e.key] == e.value);
}

/// Pulsing "you are here" dot.
class UserLocationDot extends StatefulWidget {
  const UserLocationDot({super.key});

  @override
  State<UserLocationDot> createState() => _UserLocationDotState();
}

class _UserLocationDotState extends State<UserLocationDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = context.palette.accent;
    return Semantics(
      label: 'Your location',
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = Curves.easeOut.transform(_c.value);
          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 16 + 30 * t,
                height: 16 + 30 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: 0.35 * (1 - t)),
                ),
              ),
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: const [
                    BoxShadow(color: Color(0x55000000), blurRadius: 6),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
