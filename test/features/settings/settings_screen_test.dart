import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/services/location_service.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/core/utils/formatters.dart';
import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/core/widgets/property_card.dart';
import 'package:foretrackp1/features/settings/application/settings_controller.dart';
import 'package:foretrackp1/features/settings/presentation/settings_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fixtures.dart';

class _FakeLocation implements LocationService {
  @override
  Future<LocationAccess> checkAccess() async => LocationAccess.denied;
  @override
  Future<LocationAccess> requestAccess() async => LocationAccess.denied;
  @override
  Future<bool> openSettings() async => true;
  @override
  Future<GeoPoint> currentPosition() => throw UnimplementedError();
  @override
  Stream<GeoPoint> positionStream({int distanceFilterMeters = 25}) =>
      const Stream.empty();
}

void main() {
  testWidgets('theme and distance unit update and persist', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWith((ref) => prefs),
        locationServiceProvider.overrideWith((ref) => _FakeLocation()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(theme: AppTheme.dark, home: const SettingsScreen()),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('Light'));
    await tester.pump();
    expect(container.read(settingsProvider).themeMode, AppThemeMode.light);
    expect(prefs.getString('settings.theme'), 'light');

    await tester.tap(find.text('Kilometers'));
    await tester.pump();
    expect(
      container.read(settingsProvider).distanceUnit,
      DistanceUnit.kilometers,
    );
    expect(prefs.getString('settings.unit'), 'kilometers');

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(
          body: PropertyCard(
            property: buildProperty(),
            onTap: () {},
            distanceMiles: 5,
            unit: container.read(settingsProvider).distanceUnit,
          ),
        ),
      ),
    );
    expect(find.textContaining('km'), findsWidgets);
  });
}
