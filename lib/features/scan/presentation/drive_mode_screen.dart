import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// TODO(workstream-a): Drive Mode. See docs/tasks/05-drive-mode.md.
class DriveModeScreen extends StatelessWidget {
  const DriveModeScreen({super.key});

  @override
  Widget build(BuildContext context) => const FeaturePlaceholder(
    title: 'Drive Mode',
    icon: AppIcons.drive,
    summary:
        'Live location surfaces properties within ~0.25 mi on large, '
        'glanceable cards with a gentle haptic when one comes into range.',
    taskDoc: 'docs/tasks/05-drive-mode.md',
    workstream: 'Workstream A',
    showBack: true,
  );
}
