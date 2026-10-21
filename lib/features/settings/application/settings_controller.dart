import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/utils/formatters.dart';

part 'settings_controller.g.dart';

enum AppThemeMode {
  system('System'),
  light('Light'),
  dark('Dark');

  const AppThemeMode(this.label);

  final String label;
}

class AppSettings {
  const AppSettings({
    this.themeMode = AppThemeMode.dark,
    this.distanceUnit = DistanceUnit.miles,
    this.savedSearchAlerts = true,
    this.watchlistAlerts = true,
    this.driveModeHaptics = true,
    this.onboardingComplete = false,
    this.simulateOffline = false,
  });

  final AppThemeMode themeMode;
  final DistanceUnit distanceUnit;
  final bool savedSearchAlerts;
  final bool watchlistAlerts;
  final bool driveModeHaptics;
  final bool onboardingComplete;

  /// Developer toggle: makes the mock data source behave as if offline.
  final bool simulateOffline;

  AppSettings copyWith({
    AppThemeMode? themeMode,
    DistanceUnit? distanceUnit,
    bool? savedSearchAlerts,
    bool? watchlistAlerts,
    bool? driveModeHaptics,
    bool? onboardingComplete,
    bool? simulateOffline,
  }) => AppSettings(
    themeMode: themeMode ?? this.themeMode,
    distanceUnit: distanceUnit ?? this.distanceUnit,
    savedSearchAlerts: savedSearchAlerts ?? this.savedSearchAlerts,
    watchlistAlerts: watchlistAlerts ?? this.watchlistAlerts,
    driveModeHaptics: driveModeHaptics ?? this.driveModeHaptics,
    onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    simulateOffline: simulateOffline ?? this.simulateOffline,
  );
}

/// Must be overridden in `main()` with the loaded instance.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('sharedPreferencesProvider must be overridden');

@Riverpod(keepAlive: true)
class Settings extends _$Settings {
  static const _kTheme = 'settings.theme';
  static const _kUnit = 'settings.unit';
  static const _kSearchAlerts = 'settings.alerts.search';
  static const _kWatchAlerts = 'settings.alerts.watchlist';
  static const _kDriveHaptics = 'settings.drive.haptics';
  static const _kOnboarded = 'settings.onboarded';
  static const _kOffline = 'settings.dev.offline';

  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  @override
  AppSettings build() {
    final p = ref.watch(sharedPreferencesProvider);
    T byName<T extends Enum>(List<T> values, String? name, T fallback) =>
        values.where((v) => v.name == name).firstOrNull ?? fallback;
    return AppSettings(
      themeMode: byName(
        AppThemeMode.values,
        p.getString(_kTheme),
        AppThemeMode.dark,
      ),
      distanceUnit: byName(
        DistanceUnit.values,
        p.getString(_kUnit),
        DistanceUnit.miles,
      ),
      savedSearchAlerts: p.getBool(_kSearchAlerts) ?? true,
      watchlistAlerts: p.getBool(_kWatchAlerts) ?? true,
      driveModeHaptics: p.getBool(_kDriveHaptics) ?? true,
      onboardingComplete: p.getBool(_kOnboarded) ?? false,
      simulateOffline: p.getBool(_kOffline) ?? false,
    );
  }

  Future<void> setThemeMode(AppThemeMode v) async {
    state = state.copyWith(themeMode: v);
    await _prefs.setString(_kTheme, v.name);
  }

  Future<void> setDistanceUnit(DistanceUnit v) async {
    state = state.copyWith(distanceUnit: v);
    await _prefs.setString(_kUnit, v.name);
  }

  Future<void> setSavedSearchAlerts(bool v) async {
    state = state.copyWith(savedSearchAlerts: v);
    await _prefs.setBool(_kSearchAlerts, v);
  }

  Future<void> setWatchlistAlerts(bool v) async {
    state = state.copyWith(watchlistAlerts: v);
    await _prefs.setBool(_kWatchAlerts, v);
  }

  Future<void> setDriveModeHaptics(bool v) async {
    state = state.copyWith(driveModeHaptics: v);
    await _prefs.setBool(_kDriveHaptics, v);
  }

  Future<void> setOnboardingComplete(bool v) async {
    state = state.copyWith(onboardingComplete: v);
    await _prefs.setBool(_kOnboarded, v);
  }

  Future<void> setSimulateOffline(bool v) async {
    state = state.copyWith(simulateOffline: v);
    await _prefs.setBool(_kOffline, v);
  }
}
