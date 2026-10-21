import 'package:material_ui/material_ui.dart';

import '../errors.dart';
import '../theme/app_palette.dart';
import '../theme/tokens.dart';
import 'app_icons.dart';

/// Centered icon + title + message + optional action. Base for empty,
/// error, and offline states so no screen is ever blank.
class StateMessage extends StatelessWidget {
  const StateMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.iconColor,
    this.compact = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Color? iconColor;

  /// Tighter layout for use inside sheets and cards.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final color = iconColor ?? p.accent;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: compact ? AppSpacing.lg : AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: compact ? 56 : 72,
              height: compact ? 56 : 72,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: compact ? 26 : 32, color: color),
            ),
            SizedBox(height: compact ? AppSpacing.md : AppSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: compact ? t.titleMedium : t.titleLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              message,
              textAlign: TextAlign.center,
              style: t.bodyMedium!.copyWith(color: p.textSecondary),
            ),
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: compact ? AppSpacing.md : AppSpacing.xl),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = AppIcons.empty,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final String title;
  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) => StateMessage(
    icon: icon,
    title: title,
    message: message,
    actionLabel: actionLabel,
    onAction: onAction,
    compact: compact,
  );
}

/// Renders the right message for [error]: offline vs generic failure.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.error,
    this.onRetry,
    this.compact = false,
  });

  final Object error;
  final VoidCallback? onRetry;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (error is OfflineException) {
      return OfflineState(onRetry: onRetry, compact: compact);
    }
    return StateMessage(
      icon: AppIcons.error,
      iconColor: context.palette.danger,
      title: 'Something went wrong',
      message: error is AppException
          ? (error as AppException).message
          : 'We couldn\'t load properties right now. Please try again.',
      actionLabel: onRetry == null ? null : 'Try again',
      onAction: onRetry,
      compact: compact,
    );
  }
}

class OfflineState extends StatelessWidget {
  const OfflineState({super.key, this.onRetry, this.compact = false});

  final VoidCallback? onRetry;
  final bool compact;

  @override
  Widget build(BuildContext context) => StateMessage(
    icon: AppIcons.offline,
    iconColor: context.palette.textSecondary,
    title: 'You\'re offline',
    message:
        'Check your connection. Saved properties and notes are still available in your Watchlist.',
    actionLabel: onRetry == null ? null : 'Retry',
    onAction: onRetry,
    compact: compact,
  );
}
