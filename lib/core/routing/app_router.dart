import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/property/presentation/property_detail_screen.dart';
import '../../features/scan/presentation/drive_mode_screen.dart';
import '../../features/scan/presentation/scan_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/settings/application/settings_controller.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/watchlist/presentation/watchlist_screen.dart';
import '../theme/tokens.dart';
import 'app_shell.dart';

part 'app_router.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

abstract final class Routes {
  static const onboarding = '/onboarding';
  static const scan = '/scan';
  static const search = '/search';
  static const watchlist = '/watchlist';
  static const settings = '/settings';
  static const drive = '/drive';
  static String property(String id) => '/property/$id';
}

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // Re-evaluate redirects when onboarding completes without rebuilding the
  // router itself.
  final onboarded = ValueNotifier<bool>(
    ref.read(settingsProvider).onboardingComplete,
  );
  ref
    ..listen(
      settingsProvider.select((s) => s.onboardingComplete),
      (_, v) => onboarded.value = v,
    )
    ..onDispose(onboarded.dispose);

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.scan,
    refreshListenable: onboarded,
    redirect: (context, state) {
      final atOnboarding = state.matchedLocation == Routes.onboarding;
      if (!onboarded.value) return atOnboarding ? null : Routes.onboarding;
      if (atOnboarding) return Routes.scan;
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.onboarding,
        pageBuilder: (context, state) =>
            _fadePage(state, const OnboardingScreen()),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.scan,
                builder: (context, state) => const ScanScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.search,
                builder: (context, state) => SearchScreen(
                  focusOnOpen: state.uri.queryParameters['focus'] == '1',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.watchlist,
                builder: (context, state) => WatchlistScreen(
                  showSearches: state.uri.queryParameters.containsKey('search'),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/property/:id',
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => _slidePage(
          state,
          PropertyDetailScreen(
            propertyId: state.pathParameters['id']!,
            heroTag: state.extra as String?,
          ),
        ),
      ),
      GoRoute(
        path: Routes.drive,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) =>
            _fadePage(state, const DriveModeScreen()),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}

/// 250ms ease-out slide + fade, used for the detail screen so the card→detail
/// hero animation reads clearly.
CustomTransitionPage<void> _slidePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.medium,
    reverseTransitionDuration: AppMotion.fast,
    transitionsBuilder: (context, animation, secondary, child) {
      final curved = CurvedAnimation(parent: animation, curve: AppMotion.curve);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.slow,
    transitionsBuilder: (context, animation, secondary, child) =>
        FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: AppMotion.curve),
          child: child,
        ),
  );
}
