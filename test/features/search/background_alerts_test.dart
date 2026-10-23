import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/database/app_database.dart';
import 'package:foretrackp1/core/database/database_providers.dart';
import 'package:foretrackp1/core/services/notification_service.dart';
import 'package:foretrackp1/features/search/application/background_alerts.dart';
import 'package:foretrackp1/features/settings/application/settings_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Notifier implements NotificationService {
  _Notifier({this.fail = false});
  final bool fail;
  bool initialized = false;
  @override
  Future<bool> initialize({void Function(String payload)? onTap}) async {
    if (fail) throw Exception('no plugin');
    return initialized = true;
  }

  @override
  Future<bool> requestPermission() async => true;
  @override
  Future<bool?> permissionEnabled() async => true;
  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProviderContainer> container({
    required bool onboarded,
    required NotificationService notifier,
  }) async {
    SharedPreferences.setMockInitialValues({'settings.onboarded': onboarded});
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    return ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        appDatabaseProvider.overrideWithValue(db),
        notificationServiceProvider.overrideWithValue(notifier),
      ],
    );
  }

  test('does nothing before onboarding', () async {
    final notifier = _Notifier();
    final ok = await runBackgroundAlertCheck(
      await container(onboarded: false, notifier: notifier),
    );
    expect(ok, isTrue);
    expect(notifier.initialized, isFalse);
  });

  test('runs the check and records what was announced', () async {
    final notifier = _Notifier();
    final ok = await runBackgroundAlertCheck(
      await container(onboarded: true, notifier: notifier),
    );
    expect(ok, isTrue);
    expect(notifier.initialized, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('alerts.watchlistNotified'), isNotNull);
  });

  test('reports failure so the OS retries', () async {
    final ok = await runBackgroundAlertCheck(
      await container(onboarded: true, notifier: _Notifier(fail: true)),
    );
    expect(ok, isFalse);
  });
}
