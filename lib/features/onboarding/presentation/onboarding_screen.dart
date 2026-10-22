import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/services/location_service.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/widgets/app_icons.dart';
import '../../settings/application/settings_controller.dart';

const _disclaimer =
    'Data is for informational purposes, may be incomplete or delayed, and should be verified with county records.';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  bool _requesting = false;
  LocationAccess? _access;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page >= 3) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(_page + 1);
    } else {
      _controller.animateToPage(
        _page + 1,
        duration: const Duration(milliseconds: 275),
        curve: Curves.easeOutCubic,
      );
    }
  }

  Future<void> _finish() =>
      ref.read(settingsProvider.notifier).setOnboardingComplete(true);

  Future<void> _requestLocation() async {
    if (_requesting) return;
    setState(() => _requesting = true);
    try {
      final access = await ref.read(locationServiceProvider).requestAccess();
      if (!mounted) return;
      setState(() => _access = access);
      if (access == LocationAccess.granted) await _finish();
    } catch (_) {
      if (mounted) setState(() => _access = LocationAccess.denied);
    } finally {
      if (mounted) setState(() => _requesting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _finish,
                  child: const Text('Skip'),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (page) => setState(() => _page = page),
                  children: [
                    _IntroPage(
                      icon: AppIcons.scan,
                      title: 'Scan nearby',
                      description:
                          'See every foreclosure around you in seconds.',
                      illustration: _MiniMap(palette: p),
                    ),
                    const _IntroPage(
                      icon: AppIcons.saved,
                      title: 'Save properties',
                      description: 'Track the ones you care about. Add notes and tags, and see status changes.',
                    ),
                    const _IntroPage(
                      icon: AppIcons.bell,
                      title: 'Get alerted',
                      description: 'Never miss a new one. Save a search to see fresh matches.',
                    ),
                    _IntroPage(
                      icon: AppIcons.nearMe,
                      title: 'Find properties near you',
                      description: 'Allow location to show foreclosures near you and help in Drive Mode. We never sell or share your location.',
                      illustration: _access == LocationAccess.deniedForever
                          ? OutlinedButton(
                              onPressed: () => ref
                                  .read(locationServiceProvider)
                                  .openSettings(),
                              child: const Text('Open Settings'),
                            )
                          : _access == LocationAccess.serviceDisabled
                          ? const Text(
                              'Location services are turned off. You can enable them later in Settings.',
                            )
                          : null,
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (index) => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 16,
                    ),
                    child: Container(
                      width: index == _page ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == _page ? p.accent : p.border,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),
              Text(
                _disclaimer,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: p.textSecondary),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _requesting
                      ? null
                      : _page == 3
                      ? _requestLocation
                      : _next,
                  child: Text(
                    _page == 3
                        ? 'Allow location'
                        : _page == 2
                        ? 'Get started'
                        : 'Next',
                  ),
                ),
              ),
              if (_page == 3)
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton(
                    onPressed: _finish,
                    child: const Text('Not now'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroPage extends StatelessWidget {
  const _IntroPage({
    required this.icon,
    required this.title,
    required this.description,
    this.illustration,
  });

  final IconData icon;
  final String title;
  final String description;
  final Widget? illustration;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 190,
          child: Center(
            child:
                illustration ??
                Container(
                  width: 124,
                  height: 124,
                  decoration: BoxDecoration(
                    color: p.accentSoft,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Icon(icon, size: 64, color: p.accent),
                ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
        Text(
          description,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: p.textSecondary),
        ),
      ],
    );
  }
}

class _MiniMap extends StatelessWidget {
  const _MiniMap({required this.palette});
  final AppPalette palette;

  @override
  Widget build(BuildContext context) => Container(
    width: 230,
    height: 165,
    decoration: BoxDecoration(
      color: palette.surface,
      border: Border.all(color: palette.border),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Stack(
      children: [
        const Positioned(
          left: 20,
          top: 22,
          child: Icon(
            AppIcons.pin,
            color: BrandColors.preForeclosure,
            size: 36,
          ),
        ),
        const Positioned(
          right: 34,
          top: 51,
          child: Icon(AppIcons.pin, color: BrandColors.auction, size: 36),
        ),
        const Positioned(
          left: 89,
          bottom: 24,
          child: Icon(AppIcons.pin, color: BrandColors.bankOwned, size: 36),
        ),
        Center(child: Icon(AppIcons.nearMe, color: palette.accent, size: 28)),
      ],
    ),
  );
}
