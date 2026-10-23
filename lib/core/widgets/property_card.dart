import 'package:material_ui/material_ui.dart';

import '../../features/property/domain/property.dart';
import '../../features/property/domain/property_stage.dart';
import '../theme/app_palette.dart';
import '../theme/app_theme.dart';
import '../theme/tokens.dart';
import '../utils/formatters.dart';
import 'app_icons.dart';
import 'auction_urgency.dart';
import 'pressable.dart';
import 'property_image.dart';
import 'stage_badge.dart';

/// Hero tag shared by a card image and the detail carousel.
String propertyHeroTag(String scope, String id) => 'property-image-$scope-$id';

/// Property summary card: image, stage, price, equity, address, distance.
///
/// [compact] renders a horizontal row for dense lists (map sheet, watchlist).
class PropertyCard extends StatelessWidget {
  const PropertyCard({
    super.key,
    required this.property,
    required this.onTap,
    this.distanceMiles,
    this.unit = DistanceUnit.miles,
    this.heroTag,
    this.compact = false,
    this.isSaved = false,
    this.onToggleSave,
    this.footer,
    this.now,
  });

  final Property property;
  final VoidCallback onTap;
  final double? distanceMiles;
  final DistanceUnit unit;
  final String? heroTag;
  final bool compact;
  final bool isSaved;
  final VoidCallback? onToggleSave;

  /// Extra content under the card body (status changes, tags...).
  final Widget? footer;

  /// Override "now" (tests).
  final DateTime? now;

  String _semanticLabel() {
    final p = property;
    final parts = <String>[
      p.stage.label,
      p.priceAvailable
          ? '${p.headlinePriceLabel} ${Formatters.moneyFull(p.headlinePrice)}'
          : 'Price unavailable',
      if (p.equityPercent != null)
        '${p.equityPercent!.round()} percent estimated equity',
      p.address.oneLine,
      if (distanceMiles != null)
        '${Formatters.distance(distanceMiles!, unit)} away',
      if (p.upcomingAuction(now: now) case final a?)
        'auction ${Formatters.relativeDays(a, now: now)}',
      if (isSaved) 'saved',
      Formatters.updatedAgo(p.lastUpdated, now: now),
    ];
    return parts.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final card = Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: AppRadius.cardAll,
        border: p.isDark ? Border.all(color: p.border) : null,
        boxShadow: p.shadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: compact ? _compact(context) : _full(context),
    );

    // One container label for screen readers; the visual text pieces are
    // excluded so they aren't read twice, but the save button stays separate.
    return Semantics(
      container: true,
      button: true,
      label: _semanticLabel(),
      child: Pressable(onTap: onTap, child: card),
    );
  }

  Widget _image({required double radius}) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: PropertyImage(
        url: property.imageUrls.firstOrNull,
        stage: property.stage,
        seed: property.id.hashCode,
      ),
    );
    if (heroTag == null) return image;
    return Hero(tag: heroTag!, child: image);
  }

  Widget _full(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 8,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ExcludeSemantics(child: _image(radius: 0)),
              Positioned(
                left: AppSpacing.md,
                top: AppSpacing.md,
                child: ExcludeSemantics(
                  child: StageBadge(stage: property.stage, onImage: true),
                ),
              ),
              if (onToggleSave != null)
                Positioned(
                  right: AppSpacing.xs,
                  top: AppSpacing.xs,
                  child: _SaveButton(
                    saved: isSaved,
                    onPressed: onToggleSave!,
                    onImage: true,
                  ),
                ),
              if (distanceMiles != null)
                Positioned(
                  right: AppSpacing.md,
                  bottom: AppSpacing.md,
                  child: ExcludeSemantics(
                    child: _DistancePill(
                      label: Formatters.distance(distanceMiles!, unit),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _PriceRow(property: property),
                    const SizedBox(height: AppSpacing.xs),
                    _AddressBlock(property: property),
                    const SizedBox(height: AppSpacing.sm),
                    _MetaRow(property: property, now: now),
                  ],
                ),
              ),
              if (footer != null) ...[
                const SizedBox(height: AppSpacing.md),
                footer!,
              ],
              const SizedBox(height: AppSpacing.sm),
              ExcludeSemantics(
                child: Text(
                  Formatters.updatedAgo(property.lastUpdated, now: now),
                  style: Theme.of(context).textTheme.bodySmall!
                      .copyWith(color: p.textSecondary, fontSize: 11.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _compact(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 92,
                height: 92,
                child: ExcludeSemantics(child: _image(radius: 14)),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: ExcludeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          StageBadge(stage: property.stage, compact: true),
                          const Spacer(),
                          if (distanceMiles != null)
                            Text(
                              Formatters.distance(distanceMiles!, unit),
                              style: t.labelMedium!.copyWith(
                                color: p.textSecondary,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      _PriceRow(property: property, dense: true),
                      const SizedBox(height: 2),
                      _AddressBlock(property: property, dense: true),
                      const SizedBox(height: 6),
                      _MetaRow(property: property, now: now, dense: true),
                    ],
                  ),
                ),
              ),
              if (onToggleSave != null)
                _SaveButton(saved: isSaved, onPressed: onToggleSave!),
            ],
          ),
          if (footer != null) ...[
            const SizedBox(height: AppSpacing.md),
            footer!,
          ],
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.property, this.dense = false});

  final Property property;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final equity = property.equityPercent;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          property.priceAvailable
              ? Formatters.moneyCompact(property.headlinePrice)
              : 'Price unavailable',
          style: dense
              ? t.titleLarge!.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 19,
                )
              : t.priceCard,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            property.priceAvailable
                ? property.headlinePriceLabel.toLowerCase()
                : '',
            style: t.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (equity != null) ...[
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              '${equity.round()}% eq.',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: t.labelMedium!.copyWith(
                color: equity >= 20 ? p.accent : p.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _AddressBlock extends StatelessWidget {
  const _AddressBlock({required this.property, this.dense = false});

  final Property property;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          property.address.street,
          style: (dense ? t.bodyMedium : t.bodyLarge)!.copyWith(
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          property.address.cityLine,
          style: t.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.property, this.now, this.dense = false});

  final Property property;
  final DateTime? now;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final t = Theme.of(context).textTheme;
    final facts = [
      if (property.propertyType == PropertyType.land)
        'Land'
      else ...[
        if (property.beds > 0 || property.sourceName == null)
          '${property.beds} bd',
        if (property.baths > 0 || property.sourceName == null)
          '${_baths(property.baths)} ba',
        if (property.sqft != null) '${Formatters.number(property.sqft)} sqft',
      ],
    ].join(' · ');
    final auction = property.upcomingAuction(now: now);

    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (facts.isNotEmpty)
          Text(facts, style: t.labelMedium!.copyWith(color: p.textSecondary)),
        if (property.sourceName != null)
          Text(
            property.sourceName!,
            style: t.labelMedium!.copyWith(color: p.textSecondary),
          ),
        if (auction != null)
          AuctionUrgency(date: auction, now: now, dense: true),
      ],
    );
  }

  static String _baths(double b) =>
      b % 1 == 0 ? b.toInt().toString() : b.toString();
}

class _DistancePill extends StatelessWidget {
  const _DistancePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xCC0B0F14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(AppIcons.pin, size: 12, color: Color(0xFFE6EDF3)),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall!
                .copyWith(color: const Color(0xFFE6EDF3)),
          ),
        ],
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton({
    required this.saved,
    required this.onPressed,
    this.onImage = false,
  });

  final bool saved;
  final VoidCallback onPressed;
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final icon = AnimatedSwitcher(
      duration: AppMotion.fast,
      transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
      child: Icon(
        saved ? AppIcons.saved : AppIcons.save,
        key: ValueKey(saved),
        size: 20,
        color: saved
            ? p.accent
            : (onImage ? const Color(0xFFE6EDF3) : p.textSecondary),
      ),
    );
    return Semantics(
      button: true,
      label: saved ? 'Remove from watchlist' : 'Save to watchlist',
      excludeSemantics: true,
      child: IconButton(
        onPressed: onPressed,
        style: onImage
            ? IconButton.styleFrom(backgroundColor: const Color(0x990B0F14))
            : null,
        icon: icon,
      ),
    );
  }
}
