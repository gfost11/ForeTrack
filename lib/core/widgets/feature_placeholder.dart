import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';
import 'app_icons.dart';

/// Designed stand-in for a screen that a teammate has yet to build.
///
/// Points at the task doc so whoever picks it up knows where to start.
/// Delete it from the route once the real screen lands.
class FeaturePlaceholder extends StatelessWidget {
  const FeaturePlaceholder({
    super.key,
    required this.title,
    required this.icon,
    required this.summary,
    required this.taskDoc,
    required this.workstream,
    this.action,
    this.showBack = false,
  });

  final String title;
  final IconData icon;
  final String summary;

  /// Repo-relative path, e.g. `docs/tasks/02-search.md`.
  final String taskDoc;

  /// e.g. "Workstream B".
  final String workstream;

  /// Optional working control (e.g. onboarding's Continue).
  final Widget? action;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        automaticallyImplyLeading: false,
        leading: showBack
            ? IconButton(
                tooltip: 'Back',
                icon: const Icon(AppIcons.back),
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: p.accentSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 36, color: p.accent),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(title, style: t.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.sm),
              Text(
                summary,
                textAlign: TextAlign.center,
                style: t.bodyMedium!.copyWith(color: p.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xl),
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: p.surface,
                  borderRadius: AppRadius.cardAll,
                  border: Border.all(color: p.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'IN PROGRESS · ${workstream.toUpperCase()}',
                      style: t.overline.copyWith(color: p.accent),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Task spec', style: t.titleSmall),
                    const SizedBox(height: 2),
                    SelectableText(
                      taskDoc,
                      style: t.bodyMedium!.copyWith(fontFamily: 'monospace'),
                    ),
                  ],
                ),
              ),
              if (action != null) ...[
                const SizedBox(height: AppSpacing.xl),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
