import 'package:material_ui/material_ui.dart';

import '../../features/property/domain/property_stage.dart';
import '../theme/app_palette.dart';

/// Network photo with a designed illustration fallback (no blank boxes).
class PropertyImage extends StatelessWidget {
  const PropertyImage({
    super.key,
    required this.url,
    required this.stage,
    this.seed = 0,
    this.fit = BoxFit.cover,
  });

  final String? url;
  final PropertyStage stage;

  /// Varies the placeholder illustration between properties.
  final int seed;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final placeholder = PropertyPlaceholder(stage: stage, seed: seed);
    if (url == null || url!.isEmpty) return placeholder;
    return Image.network(
      url!,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      semanticLabel: 'Property photo',
      frameBuilder: (context, child, frame, wasSync) {
        if (wasSync) return child;
        return Stack(
          fit: StackFit.expand,
          children: [
            placeholder,
            AnimatedOpacity(
              opacity: frame == null ? 0 : 1,
              duration: const Duration(milliseconds: 250),
              child: child,
            ),
          ],
        );
      },
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}

/// Stylized house silhouette on a stage-tinted gradient.
class PropertyPlaceholder extends StatelessWidget {
  const PropertyPlaceholder({super.key, required this.stage, this.seed = 0});

  final PropertyStage stage;
  final int seed;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final tint = p.stagePin(stage);
    return Semantics(
      label: 'No photo available',
      image: true,
      child: CustomPaint(
        painter: _HousePainter(
          tint: tint,
          base: p.isDark ? const Color(0xFF151C27) : const Color(0xFFE9EEF4),
          ink: p.isDark ? const Color(0xFF243042) : const Color(0xFFD3DBE5),
          variant: seed % 3,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _HousePainter extends CustomPainter {
  _HousePainter({
    required this.tint,
    required this.base,
    required this.ink,
    required this.variant,
  });

  final Color tint;
  final Color base;
  final Color ink;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.alphaBlend(tint.withValues(alpha: 0.18), base), base],
        ).createShader(rect),
    );

    // Ground line.
    final groundY = size.height * 0.78;
    canvas.drawRect(
      Rect.fromLTWH(0, groundY, size.width, size.height - groundY),
      Paint()..color = ink.withValues(alpha: 0.5),
    );

    // House body, scaled to the shorter side.
    final s = size.shortestSide * 0.52;
    final cx = size.width / 2 + (variant - 1) * s * 0.15;
    final bodyW = s * (variant == 2 ? 1.25 : 1.0);
    final bodyH = s * 0.62;
    final left = cx - bodyW / 2;
    final top = groundY - bodyH;
    final fill = Paint()..color = ink;
    canvas.drawRect(Rect.fromLTWH(left, top, bodyW, bodyH), fill);

    final roof = Path()
      ..moveTo(left - s * 0.08, top)
      ..lineTo(cx, top - s * (variant == 1 ? 0.5 : 0.4))
      ..lineTo(left + bodyW + s * 0.08, top)
      ..close();
    canvas.drawPath(roof, fill);

    // Door and windows in the stage tint.
    final accent = Paint()..color = tint.withValues(alpha: 0.85);
    final doorW = s * 0.16;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(cx - doorW / 2, groundY - s * 0.32, doorW, s * 0.32),
        topLeft: const Radius.circular(3),
        topRight: const Radius.circular(3),
      ),
      accent,
    );
    final win = s * 0.15;
    final winPaint = Paint()..color = base.withValues(alpha: 0.9);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left + bodyW * 0.14, top + bodyH * 0.22, win, win),
        const Radius.circular(2),
      ),
      winPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left + bodyW * 0.86 - win, top + bodyH * 0.22, win, win),
        const Radius.circular(2),
      ),
      winPaint,
    );
  }

  @override
  bool shouldRepaint(_HousePainter old) =>
      old.tint != tint ||
      old.base != base ||
      old.ink != ink ||
      old.variant != variant;
}
