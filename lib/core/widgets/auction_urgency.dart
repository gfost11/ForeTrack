import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../utils/formatters.dart';
import 'app_icons.dart';

/// Days under which an auction is flagged as urgent.
const kUrgentAuctionDays = 7;

bool isAuctionUrgent(DateTime date, {DateTime? now}) {
  final d = Formatters.daysUntil(date, now: now);
  return d >= 0 && d < kUrgentAuctionDays;
}

/// "Auction in 6 days" — coral and bold when under a week away.
class AuctionUrgency extends StatelessWidget {
  const AuctionUrgency({
    super.key,
    required this.date,
    this.now,
    this.prefix = 'Auction',
    this.dense = false,
  });

  final DateTime date;
  final DateTime? now;
  final String prefix;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final urgent = isAuctionUrgent(date, now: now);
    final days = Formatters.daysUntil(date, now: now);
    final rel = Formatters.relativeDays(date, now: now);
    final past = days < 0;
    final color = urgent
        ? p.danger
        : (past ? p.textSecondary : p.textPrimary);
    final style =
        (dense
                ? Theme.of(context).textTheme.labelMedium
                : Theme.of(context).textTheme.labelLarge)!
            .copyWith(
              color: color,
              fontWeight: urgent ? FontWeight.w800 : FontWeight.w600,
            );

    final label = past ? '$prefix was $rel' : '$prefix $rel';
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          urgent ? AppIcons.clock : AppIcons.auction,
          size: dense ? 13 : 15,
          color: urgent ? p.danger : p.textSecondary,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    return Semantics(
      label: '$label${urgent ? ', urgent' : ''}',
      excludeSemantics: true,
      child: urgent
          ? Container(
              padding: EdgeInsets.symmetric(
                horizontal: dense ? 6 : 8,
                vertical: dense ? 2 : 4,
              ),
              decoration: BoxDecoration(
                color: p.danger.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: content,
            )
          : content,
    );
  }
}
