import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// TODO(workstream-c): Settings. See docs/tasks/06-onboarding-settings.md.
/// The settings state already exists: `settingsProvider`.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const FeaturePlaceholder(
    title: 'Settings',
    icon: AppIcons.settings,
    summary:
        'Theme, distance units, notification toggles and the data source '
        'disclaimer.',
    taskDoc: 'docs/tasks/06-onboarding-settings.md',
    workstream: 'Workstream C',
  );
}
