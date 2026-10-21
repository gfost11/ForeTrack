import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_icons.dart';
import '../../../core/widgets/feature_placeholder.dart';

/// TODO(workstream-a): Property Detail. See docs/tasks/01-property-detail.md.
class PropertyDetailScreen extends StatelessWidget {
  const PropertyDetailScreen({
    super.key,
    required this.propertyId,
    this.heroTag,
  });

  final String propertyId;

  /// Hero tag of the card image that opened this screen (see
  /// `propertyHeroTag`). Use it on the first carousel image.
  final String? heroTag;

  @override
  Widget build(BuildContext context) => FeaturePlaceholder(
    title: 'Property detail',
    icon: AppIcons.house,
    summary:
        'Photos, price and equity, key dates timeline, facts, lender/trustee, '
        'quick actions and the deal calculator.\n\nProperty id: $propertyId',
    taskDoc: 'docs/tasks/01-property-detail.md',
    workstream: 'Workstream A',
    showBack: true,
  );
}
