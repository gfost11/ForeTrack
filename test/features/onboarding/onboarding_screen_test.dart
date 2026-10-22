import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foretrackp1/core/services/location_service.dart';
import 'package:foretrackp1/core/theme/app_theme.dart';
import 'package:foretrackp1/core/utils/geo.dart';
import 'package:foretrackp1/features/onboarding/presentation/onboarding_screen.dart';
import 'package:foretrackp1/features/settings/application/settings_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeLocation implements LocationService {
  int requests = 0;

  @override
  Future<LocationAccess> checkAccess() async => LocationAccess.denied;
  @override
  Future<LocationAccess> requestAccess() async {
    requests++;
    return LocationAccess.denied;
  }

  @override
  Future<bool> openSettings() async => true;
  @override
  Future<GeoPoint> currentPosition() => throw UnimplementedError();
  @override
  Stream<GeoPoint> positionStream({int distanceFilterMeters = 25}) =>
      const Stream.empty();
}

void main() {
  Future<(ProviderContainer, _FakeLocation)> pumpOnboarding(
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final location = _FakeLocation();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWith((ref) => prefs),
        locationServiceProvider.overrideWith((ref) => location),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const OnboardingScreen(),
        ),
      ),
    );
    return (container, location);
  }

  testWidgets('Skip completes onboarding and persists it', (tester) async {
    final (container, _) = await pumpOnboarding(tester);
    expect(find.textContaining('verified with county records'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pump();
    expect(container.read(settingsProvider).onboardingComplete, true);
    expect(
      container.read(sharedPreferencesProvider).getBool('settings.onboarded'),
      true,
    );
  });

  testWidgets('Allow location requests permission and denial does not block', (
    tester,
  ) async {
    final (container, location) = await pumpOnboarding(tester);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Allow location'));
    await tester.pump();
    expect(location.requests, 1);
    await tester.tap(find.text('Not now'));
    await tester.pump();
    expect(container.read(settingsProvider).onboardingComplete, true);
  });
}
