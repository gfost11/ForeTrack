import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';

/// Label + big number tile used for key figures (value, bid, equity...).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.valueColor,
    this.icon,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final String? caption;
  final Color? valueColor;
  final IconData? icon;

  /// Tints the tile with the accent color (e.g. for profit/equity).
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;

    return Semantics(
      label: '$label: $value${caption != null ? ', $caption' : ''}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg - 2),
        decoration: BoxDecoration(
          color: emphasized ? p.accentSoft : p.elevated,
          borderRadius: BorderRadius.circular(AppRadius.card - 4),
          border: p.isDark && !emphasized ? Border.all(color: p.border) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 14, color: p.textSecondary),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    label.toUpperCase(),
                    style: t.overline.copyWith(color: p.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: t.headlineSmall!.copyWith(
                  fontWeight: FontWeight.w800,
                  color: valueColor ?? (emphasized ? p.accent : p.textPrimary),
                ),
              ),
            ),
            if (caption != null) ...[
              const SizedBox(height: 2),
              Text(
                caption!,
                style: t.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
