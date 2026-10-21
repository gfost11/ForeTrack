import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/tokens.dart';

/// Animates a light sweep across all [SkeletonBox]es below it.
class Shimmer extends StatefulWidget {
  const Shimmer({super.key, required this.child});

  final Widget child;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Semantics(
      label: 'Loading',
      liveRegion: true,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _controller,
          child: widget.child,
          builder: (context, child) {
            final dx = _controller.value * 2 - 1;
            return ShaderMask(
              blendMode: BlendMode.srcATop,
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment(dx - 1, -0.3),
                end: Alignment(dx + 1, 0.3),
                colors: [p.shimmerBase, p.shimmerHighlight, p.shimmerBase],
                stops: const [0.25, 0.5, 0.75],
              ).createShader(bounds),
              child: child,
            );
          },
        ),
      ),
    );
  }
}

class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height = 14,
    this.radius = 8,
  });

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.palette.shimmerBase,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Placeholder matching [PropertyCard]'s layout.
class PropertyCardSkeleton extends StatelessWidget {
  const PropertyCardSkeleton({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    const body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SkeletonBox(width: 120, height: 22),
        SizedBox(height: AppSpacing.sm),
        SkeletonBox(width: 200),
        SizedBox(height: AppSpacing.sm),
        SkeletonBox(width: 150, height: 12),
      ],
    );
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: AppRadius.cardAll,
        border: p.isDark ? Border.all(color: p.border) : null,
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: compact
          ? const Row(
              children: [
                SkeletonBox(width: 88, height: 88, radius: 14),
                SizedBox(width: AppSpacing.md),
                Expanded(child: body),
              ],
            )
          : const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 150, radius: 14),
                SizedBox(height: AppSpacing.md),
                body,
              ],
            ),
    );
  }
}

/// A shimmering list of card skeletons.
class SkeletonList extends StatelessWidget {
  const SkeletonList({
    super.key,
    this.count = 4,
    this.compact = true,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
    this.shrinkWrap = false,
  });

  final int count;
  final bool compact;
  final EdgeInsets padding;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ListView.separated(
        padding: padding,
        shrinkWrap: shrinkWrap,
        physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
        itemCount: count,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (_, _) => PropertyCardSkeleton(compact: compact),
      ),
    );
  }
}
