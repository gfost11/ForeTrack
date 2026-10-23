import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/services/notification_service.dart';
import '../../settings/application/settings_controller.dart';
import 'alert_checker.dart';

/// Foreground-only MVP refresh. A production background worker can replace
/// this host once the app has a real data feed and platform scheduling.
class BackgroundRefresh extends ConsumerStatefulWidget {
  const BackgroundRefresh({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<BackgroundRefresh> createState() => _BackgroundRefreshState();
}

class _BackgroundRefreshState extends ConsumerState<BackgroundRefresh> {
  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await ref
          .read(notificationServiceProvider)
          .initialize(
            onTap: (payload) {
              if (payload.startsWith('property:')) {
                ref
                    .read(appRouterProvider)
                    .go(Routes.property(payload.substring(9)));
              } else if (payload.startsWith('search:')) {
                ref
                    .read(appRouterProvider)
                    .go('${Routes.watchlist}?search=${payload.substring(7)}');
              }
            },
          );
      unawaited(_check());
    });
    _timer = Timer.periodic(const Duration(minutes: 2), (_) => _check());
    _lifecycle = AppLifecycleListener(onResume: _check);
  }

  Future<void> _check() async {
    if (!mounted ||
        _checking ||
        !ref.read(settingsProvider).onboardingComplete) {
      return;
    }
    _checking = true;
    try {
      await ref.read(alertCheckerProvider).run();
    } catch (_) {
      // Foreground refresh is opportunistic; the next resume/timer retries.
    } finally {
      _checking = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
