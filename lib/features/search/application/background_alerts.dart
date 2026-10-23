import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../../../core/services/notification_service.dart';
import '../../settings/application/settings_controller.dart';
import 'alert_checker.dart';

/// Also the iOS BGTaskScheduler identifier; keep it in sync with
/// `BGTaskSchedulerPermittedIdentifiers` in `ios/Runner/Info.plist`.
const alertCheckTask = 'com.gfost11.foretrack.alertCheck';

/// Schedules the periodic alert check that runs while the app is closed.
///
/// Android runs it about every 30 minutes on a network connection (the OS
/// may batch or delay it). iOS decides when to run app refreshes itself,
/// based on how often the app is used. [BackgroundRefresh] still checks
/// while the app is open.
Future<void> scheduleBackgroundAlerts() async {
  if (kIsWeb ||
      (defaultTargetPlatform != TargetPlatform.android &&
          defaultTargetPlatform != TargetPlatform.iOS)) {
    return;
  }
  await Workmanager().initialize(alertCallbackDispatcher);
  await Workmanager().registerPeriodicTask(
    alertCheckTask,
    alertCheckTask,
    frequency: const Duration(minutes: 30),
    initialDelay: const Duration(minutes: 15),
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
}

@pragma('vm:entry-point')
void alertCallbackDispatcher() {
  Workmanager().executeTask((task, _) async {
    final prefs = await SharedPreferences.getInstance();
    return runBackgroundAlertCheck(
      ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      ),
    );
  });
}

/// One background alert check. Returns false so the OS retries on failure.
@visibleForTesting
Future<bool> runBackgroundAlertCheck(ProviderContainer container) async {
  try {
    if (!container.read(settingsProvider).onboardingComplete) return true;
    await container.read(notificationServiceProvider).initialize();
    await container.read(alertCheckerProvider).run();
    return true;
  } catch (e) {
    debugPrint('Background alert check failed: $e');
    return false;
  } finally {
    container.dispose();
  }
}
