import 'package:material_ui/material_ui.dart';

import '../../features/property/domain/property_stage.dart';
import '../theme/app_palette.dart';
import '../theme/tokens.dart';

/// Pill showing a foreclosure stage with its signature color.
class StageBadge extends StatelessWidget {
  const StageBadge({
    super.key,
    required this.stage,
    this.compact = false,
    this.onImage = false,
  });

  final PropertyStage stage;

  /// Uses the short label (e.g. "REO") for tight layouts.
  final bool compact;

  /// Solid, high-contrast variant for use on top of photos.
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final pin = palette.stagePin(stage);
    final fg = onImage ? const Color(0xFF0B0F14) : palette.stageForeground(stage);
    final bg = onImage ? pin : palette.stageBackground(stage);

    return Semantics(
      label: 'Stage: ${stage.label}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm + 2,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: AppRadius.chipAll,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!onImage) ...[
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: pin, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              compact ? stage.shortLabel : stage.label,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
