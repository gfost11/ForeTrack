import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/tokens.dart';
import 'app_icons.dart';

/// Toggleable chip used in filter sheets and quick filters.
class AppFilterChip extends StatelessWidget {
  const AppFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.color,
    this.icon,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  /// Accent used for the selected state (defaults to the brand accent).
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final accent = color ?? p.accent;
    final text = Theme.of(context).textTheme.labelLarge!;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kMinTapTarget),
        child: Center(
          widthFactor: 1,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: AppRadius.chipAll,
              onTap: () {
                HapticFeedback.selectionClick();
                onSelected(!selected);
              },
              child: AnimatedContainer(
                duration: AppMotion.fast,
                curve: AppMotion.curve,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md + 2,
                  vertical: AppSpacing.sm + 1,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? accent.withValues(alpha: p.isDark ? 0.18 : 0.12)
                      : p.elevated,
                  borderRadius: AppRadius.chipAll,
                  border: Border.all(
                    color: selected ? accent : p.border,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(
                        icon,
                        size: 16,
                        color: selected ? accent : p.textSecondary,
                      ),
                      const SizedBox(width: 6),
                    ] else if (color != null) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      label,
                      style: text.copyWith(
                        color: selected ? p.textPrimary : p.textSecondary,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Compact chip representing an active filter. Tapping removes it.
class RemovableChip extends StatelessWidget {
  const RemovableChip({
    super.key,
    required this.label,
    required this.onRemove,
    this.color,
  });

  final String label;
  final VoidCallback onRemove;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Semantics(
      button: true,
      label: 'Remove filter $label',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kMinTapTarget),
        child: Center(
          widthFactor: 1,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: AppRadius.chipAll,
              onTap: () {
                HapticFeedback.selectionClick();
                onRemove();
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.sm,
                  AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: p.accentSoft,
                  borderRadius: AppRadius.chipAll,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (color != null) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      label,
                      style: Theme.of(context).textTheme.labelMedium!
                          .copyWith(color: p.textPrimary),
                    ),
                    const SizedBox(width: 4),
                    Icon(AppIcons.close, size: 14, color: p.textSecondary),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small read-only tag (e.g. user tags like "Drive by").
class TagPill extends StatelessWidget {
  const TagPill({super.key, required this.label, this.color, this.icon});

  final String label;
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final c = color ?? p.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: c),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall!.copyWith(color: c),
          ),
        ],
      ),
    );
  }
}
