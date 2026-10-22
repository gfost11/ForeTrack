import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/tokens.dart';
import 'features/settings/application/settings_controller.dart';
import 'features/search/application/background_refresh.dart';

class ForeTrackApp extends ConsumerWidget {
  const ForeTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final mode = ref.watch(settingsProvider.select((s) => s.themeMode));

    return BackgroundRefresh(
      child: MaterialApp.router(
        title: 'ForeTrack',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: switch (mode) {
          AppThemeMode.system => ThemeMode.system,
          AppThemeMode.light => ThemeMode.light,
          AppThemeMode.dark => ThemeMode.dark,
        },
        themeAnimationDuration: AppMotion.slow,
        themeAnimationCurve: AppMotion.curve,
        routerConfig: router,
      ),
    );
  }
}
