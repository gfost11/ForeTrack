import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/watchlist/application/watchlist_controller.dart';
import '../theme/app_palette.dart';
import '../utils/haptics.dart';
import '../widgets/app_icons.dart';

/// Bottom navigation shell: Scan, Search, Watchlist, Settings.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final unseen = ref.watch(unseenWatchlistCountProvider).value ?? 0;
    return Scaffold(
      body: shell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: p.border)),
        ),
        child: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (i) {
            Haptics.selection();
            // Re-tapping the active tab returns it to its root.
            shell.goBranch(i, initialLocation: i == shell.currentIndex);
          },
          destinations: [
            const NavigationDestination(
              icon: Icon(AppIcons.scan),
              selectedIcon: Icon(AppIcons.scanActive),
              label: 'Scan',
            ),
            const NavigationDestination(
              icon: Icon(AppIcons.search),
              selectedIcon: Icon(AppIcons.searchActive),
              label: 'Search',
            ),
            NavigationDestination(
              icon: unseen == 0
                  ? const Icon(AppIcons.watchlist)
                  : Badge.count(
                      count: unseen,
                      child: const Icon(AppIcons.watchlist),
                    ),
              selectedIcon: unseen == 0
                  ? const Icon(AppIcons.watchlistActive)
                  : Badge.count(
                      count: unseen,
                      child: const Icon(AppIcons.watchlistActive),
                    ),
              label: 'Watchlist',
            ),
            const NavigationDestination(
              icon: Icon(AppIcons.settings),
              selectedIcon: Icon(AppIcons.settingsActive),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
