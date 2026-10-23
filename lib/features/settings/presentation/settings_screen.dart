import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/location_service.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/segmented_control.dart';
import '../../property/data/property_providers.dart';
import '../../property/data/hud_reo_property_repository.dart';
import '../../property/data/property_repository.dart';
import '../../search/application/alert_checker.dart';
import '../application/settings_controller.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  LocationAccess? _locationAccess;
  bool? _notificationsEnabled;

  @override
  void initState() {
    super.initState();
    _refreshLocation();
    _refreshNotifications();
  }

  Future<void> _refreshNotifications() async {
    try {
      final enabled = await ref
          .read(notificationServiceProvider)
          .permissionEnabled();
      if (mounted) setState(() => _notificationsEnabled = enabled);
    } catch (_) {
      // The platform may not expose notification permission status.
    }
  }

  Future<void> _refreshLocation() async {
    try {
      final access = await ref.read(locationServiceProvider).checkAccess();
      if (mounted) setState(() => _locationAccess = access);
    } catch (_) {
      if (mounted) setState(() => _locationAccess = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final controller = ref.read(settingsProvider.notifier);
    final p = context.palette;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          const _SectionTitle('Appearance'),
          const _SettingLabel(icon: AppIcons.theme, label: 'Theme'),
          AppSegmentedControl<AppThemeMode>(
            segments: const [
              Segment(AppThemeMode.system, 'System', icon: AppIcons.system),
              Segment(AppThemeMode.light, 'Light', icon: AppIcons.sun),
              Segment(AppThemeMode.dark, 'Dark', icon: AppIcons.moon),
            ],
            selected: settings.themeMode,
            onChanged: controller.setThemeMode,
          ),
          const _SectionTitle('Units'),
          const _SettingLabel(icon: AppIcons.units, label: 'Distance'),
          AppSegmentedControl<DistanceUnit>(
            segments: const [
              Segment(DistanceUnit.miles, 'Miles'),
              Segment(DistanceUnit.kilometers, 'Kilometers'),
            ],
            selected: settings.distanceUnit,
            onChanged: controller.setDistanceUnit,
          ),
          const _SectionTitle('Notifications'),
          if (_notificationsEnabled == false)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(AppIcons.error),
              title: const Text('Notifications are off for this app'),
              subtitle: const Text(
                'Enable them to receive saved-search alerts.',
              ),
              trailing: TextButton(
                onPressed: () async {
                  await ref
                      .read(notificationServiceProvider)
                      .requestPermission();
                  if (mounted) await _refreshNotifications();
                },
                child: const Text('Enable'),
              ),
            ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('New matches for saved searches'),
            value: settings.savedSearchAlerts,
            onChanged: controller.setSavedSearchAlerts,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Watchlist status changes'),
            value: settings.watchlistAlerts,
            onChanged: controller.setWatchlistAlerts,
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Drive Mode haptics'),
            value: settings.driveModeHaptics,
            onChanged: controller.setDriveModeHaptics,
          ),
          const _SectionTitle('Location'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(AppIcons.nearMe),
            title: const Text('Location access'),
            subtitle: Text(switch (_locationAccess) {
              LocationAccess.granted => 'Allowed',
              LocationAccess.denied => 'Not allowed',
              LocationAccess.deniedForever => 'Blocked in system settings',
              LocationAccess.serviceDisabled => 'Location services off',
              null => 'Status unavailable',
            }),
            trailing: TextButton(
              onPressed: () async {
                await ref.read(locationServiceProvider).openSettings();
                if (mounted) await _refreshLocation();
              },
              child: const Text('Manage'),
            ),
          ),
          const _SectionTitle('Data & legal'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Data is for informational purposes, may be incomplete or delayed, and should be verified with county records.',
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: p.textSecondary),
            ),
          ),
          if (hudDataMode)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(AppIcons.info),
              title: const Text('HUD FHA REO data'),
              subtitle: const Text(
                'Real bank-owned homes. Quarterly snapshot; limited coverage and no prices.',
              ),
              trailing: const Icon(AppIcons.forward),
              onTap: () => launchUrl(
                Uri.parse(HudReoPropertyRepository.sourceUrl),
                mode: LaunchMode.externalApplication,
              ),
            )
          else
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(AppIcons.info),
              title: Text('Sample data'),
              subtitle: Text(
                'Synthetic properties in Baton Rouge, Houston, and Atlanta',
              ),
            ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(AppIcons.scan),
            title: const Text('Map data'),
            subtitle: const Text('© OpenStreetMap contributors'),
            trailing: const Icon(AppIcons.forward),
            onTap: () => launchUrl(
              Uri.parse('https://www.openstreetmap.org/copyright'),
              mode: LaunchMode.externalApplication,
            ),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('App version'),
            trailing: Text('1.0.0'),
          ),
          if (ref.watch(propertyRepositoryProvider)
              is SimulatesMarketActivity) ...[
            const _SectionTitle('Sample data demo'),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Run alert check now'),
              onTap: () async {
                try {
                  final result = await ref
                      .read(alertCheckerProvider)
                      .run(simulate: true);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${result.newMatches} new matches, '
                          '${result.watchlistChanges} watchlist changes',
                        ),
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Alert check failed: $e')),
                    );
                  }
                }
              },
            ),
          ],
          if (kDebugMode) ...[
            const _SectionTitle('Developer'),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Simulate offline'),
              value: settings.simulateOffline,
              onChanged: controller.setSimulateOffline,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Replay onboarding'),
              onTap: () => controller.setOnboardingComplete(false),
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 28, bottom: 12),
    child: Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: context.palette.accent,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class _SettingLabel extends StatelessWidget {
  const _SettingLabel({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
      ],
    ),
  );
}
