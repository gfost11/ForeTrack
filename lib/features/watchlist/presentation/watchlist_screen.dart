import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// TODO(workstream-b): Watchlist. See docs/tasks/03-watchlist.md.
/// Workstream C adds the "Saved searches" segment (docs/tasks/04-alerts.md).
class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) => const FeaturePlaceholder(
    title: 'Watchlist',
    icon: AppIcons.watchlist,
    summary:
        'Saved properties with status-change indicators, personal notes and '
        'tags, plus saved searches with alerts.',
    taskDoc: 'docs/tasks/03-watchlist.md',
    workstream: 'Workstream B',
  );
}
