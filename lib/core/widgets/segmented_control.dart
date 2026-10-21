import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/tokens.dart';

class Segment<T> {
  const Segment(this.value, this.label, {this.icon});

  final T value;
  final String label;
  final IconData? icon;
}

/// iOS-style segmented control with a sliding thumb.
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  final List<Segment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final index = segments.indexWhere((s) => s.value == selected);
    final text = Theme.of(context).textTheme.labelLarge!;

    return Container(
      height: kMinTapTarget,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: p.isDark ? p.surface : p.border.withValues(alpha: 0.6),
        borderRadius: AppRadius.chipAll,
        border: p.isDark ? Border.all(color: p.border) : null,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth / segments.length;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: AppMotion.medium,
                curve: AppMotion.curve,
                left: width * (index < 0 ? 0 : index),
                top: 0,
                bottom: 0,
                width: width,
                child: Container(
                  decoration: BoxDecoration(
                    color: p.isDark ? p.elevated : p.surface,
                    borderRadius: BorderRadius.circular(AppRadius.chip - 3),
                    boxShadow: p.isDark ? null : p.shadow,
                  ),
                ),
              ),
              Row(
                children: [
                  for (final s in segments)
                    Expanded(
                      child: Semantics(
                        button: true,
                        selected: s.value == selected,
                        label: s.label,
                        excludeSemantics: true,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (s.value == selected) return;
                            HapticFeedback.selectionClick();
                            onChanged(s.value);
                          },
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (s.icon != null) ...[
                                  Icon(
                                    s.icon,
                                    size: 16,
                                    color: s.value == selected
                                        ? p.textPrimary
                                        : p.textSecondary,
                                  ),
                                  const SizedBox(width: 6),
                                ],
                                Flexible(
                                  child: AnimatedDefaultTextStyle(
                                    duration: AppMotion.fast,
                                    style: text.copyWith(
                                      color: s.value == selected
                                          ? p.textPrimary
                                          : p.textSecondary,
                                      fontWeight: s.value == selected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                    child: Text(
                                      s.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
