import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/tokens.dart';

enum TimelineState { done, current, upcoming, unknown }

class TimelineEntry {
  const TimelineEntry({
    required this.title,
    required this.state,
    this.date,
    this.trailing,
    this.color,
    this.icon,
  });

  final String title;

  /// Formatted date line (e.g. "Oct 26, 2026").
  final String? date;

  /// Right-aligned emphasis text (e.g. "in 6 days").
  final Widget? trailing;
  final TimelineState state;
  final Color? color;
  final IconData? icon;
}

/// Vertical milestone timeline (default notice → auction → REO, history...).
class AppTimeline extends StatelessWidget {
  const AppTimeline({super.key, required this.entries});

  final List<TimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < entries.length; i++)
          _TimelineRow(
            entry: entries[i],
            isFirst: i == 0,
            isLast: i == entries.length - 1,
            nextState: i + 1 < entries.length ? entries[i + 1].state : null,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.entry,
    required this.isFirst,
    required this.isLast,
    required this.nextState,
  });

  final TimelineEntry entry;
  final bool isFirst;
  final bool isLast;
  final TimelineState? nextState;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final color = entry.color ?? p.accent;
    final reached =
        entry.state == TimelineState.done ||
        entry.state == TimelineState.current;
    final lineAfterReached =
        nextState == TimelineState.done || nextState == TimelineState.current;

    Widget dot;
    switch (entry.state) {
      case TimelineState.done:
        dot = Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        );
      case TimelineState.current:
        dot = Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        );
      case TimelineState.upcoming:
      case TimelineState.unknown:
        dot = Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: entry.state == TimelineState.unknown
                  ? p.border
                  : color.withValues(alpha: 0.7),
              width: 2,
            ),
          ),
        );
    }

    return Semantics(
      label: [
        entry.title,
        entry.date ?? 'date not available',
        switch (entry.state) {
          TimelineState.done => 'completed',
          TimelineState.current => 'current',
          TimelineState.upcoming => 'upcoming',
          TimelineState.unknown => '',
        },
      ].where((s) => s.isNotEmpty).join(', '),
      excludeSemantics: entry.trailing == null,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 24,
              child: Column(
                children: [
                  Container(
                    width: 2,
                    height: 6,
                    color: isFirst
                        ? Colors.transparent
                        : (reached ? color : p.border),
                  ),
                  SizedBox(height: 18, child: Center(child: dot)),
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isLast
                          ? Colors.transparent
                          : (lineAfterReached ? color : p.border),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.lg),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            entry.title,
                            style: t.titleSmall!.copyWith(
                              color: entry.state == TimelineState.unknown
                                  ? p.textSecondary
                                  : p.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            entry.date ?? 'Not yet scheduled',
                            style: t.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    if (entry.trailing != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: entry.trailing!,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
