import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/tokens.dart';

/// Map-style bottom sheet that drags up from a peek header into a full,
/// scrollable list.
class DraggableResultsSheet extends StatelessWidget {
  const DraggableResultsSheet({
    super.key,
    required this.controller,
    required this.header,
    required this.slivers,
    this.minChildSize = 0.16,
    this.initialChildSize = 0.16,
    this.maxChildSize = 0.92,
    this.snapSizes = const [0.5],
  });

  final DraggableScrollableController controller;

  /// Always-visible summary shown in the peek state.
  final Widget header;
  final List<Widget> slivers;
  final double minChildSize;
  final double initialChildSize;
  final double maxChildSize;
  final List<double> snapSizes;

  void _toggle() {
    if (!controller.isAttached) return;
    final expanded = controller.size > (minChildSize + 0.05);
    controller.animateTo(
      expanded ? minChildSize : snapSizes.first,
      duration: AppMotion.slow,
      curve: AppMotion.curve,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return DraggableScrollableSheet(
      controller: controller,
      minChildSize: minChildSize,
      initialChildSize: initialChildSize,
      maxChildSize: maxChildSize,
      snap: true,
      snapSizes: snapSizes,
      builder: (context, scrollController) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: AppRadius.sheetTop,
            border: p.isDark ? Border(top: BorderSide(color: p.border)) : null,
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 24,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: AppRadius.sheetTop,
            child: CustomScrollView(
              controller: scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Semantics(
                    button: true,
                    label: 'Results list. Double tap to expand or collapse.',
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _toggle,
                      child: Column(
                        children: [
                          const SizedBox(height: AppSpacing.sm + 2),
                          Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: p.border,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          header,
                        ],
                      ),
                    ),
                  ),
                ),
                ...slivers,
              ],
            ),
          ),
        );
      },
    );
  }
}
