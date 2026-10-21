import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/feature_placeholder.dart';
import '../../settings/application/settings_controller.dart';

/// TODO(workstream-c): Onboarding. See docs/tasks/06-onboarding-settings.md.
///
/// The router redirects here until `onboardingComplete` is true, so this
/// placeholder keeps a working Continue button.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => FeaturePlaceholder(
    title: 'Welcome to ForeTrack',
    icon: AppIcons.sparkle,
    summary:
        '3-screen intro (Scan, Save, Get alerted), location permission '
        'explainer and the data disclaimer.',
    taskDoc: 'docs/tasks/06-onboarding-settings.md',
    workstream: 'Workstream C',
    action: SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: () =>
            ref.read(settingsProvider.notifier).setOnboardingComplete(true),
        child: const Text('Continue to the map'),
      ),
    ),
  );
}
