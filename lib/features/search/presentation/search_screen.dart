import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// TODO(workstream-b): Search & Filters. See docs/tasks/02-search.md.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) => const FeaturePlaceholder(
    title: 'Search',
    icon: AppIcons.search,
    summary:
        'Search by address, city, ZIP or county with filters, sorting and '
        'removable filter chips.',
    taskDoc: 'docs/tasks/02-search.md',
    workstream: 'Workstream B',
  );
}
