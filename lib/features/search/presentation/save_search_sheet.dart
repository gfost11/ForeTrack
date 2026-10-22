import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/database_providers.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/geo.dart';
import '../../property/data/property_providers.dart';
import '../domain/property_filter.dart';

Future<bool> showSaveSearchSheet(
  BuildContext context, {
  required PropertyFilter filter,
  GeoPoint? center,
  double? radiusMiles,
}) async =>
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _SaveSearchSheet(
        filter: filter,
        center: center,
        radiusMiles: radiusMiles,
      ),
    ) ??
    false;

class _SaveSearchSheet extends ConsumerStatefulWidget {
  const _SaveSearchSheet({required this.filter, this.center, this.radiusMiles});
  final PropertyFilter filter;
  final GeoPoint? center;
  final double? radiusMiles;

  @override
  ConsumerState<_SaveSearchSheet> createState() => _SaveSearchSheetState();
}

class _SaveSearchSheetState extends ConsumerState<_SaveSearchSheet> {
  late final _name = TextEditingController(
    text: widget.filter.query.isNotEmpty
        ? widget.filter.query
        : widget.radiusMiles != null
        ? 'Properties within ${widget.radiusMiles} mi'
        : 'My search',
  );
  bool _alerts = true;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || _name.text.trim().isEmpty) return;
    setState(() => _saving = true);
    try {
      final properties = ref.read(propertyRepositoryProvider);
      final matches = widget.center != null && widget.radiusMiles != null
          ? await properties.searchByRadius(
              widget.center!,
              widget.radiusMiles!,
              filter: widget.filter,
            )
          : await properties.searchByQuery(
              widget.filter.query,
              filter: widget.filter,
            );
      await ref
          .read(savedSearchRepositoryProvider)
          .create(
            name: _name.text.trim(),
            filter: widget.filter,
            center: widget.center,
            radiusMiles: widget.radiusMiles,
            alertsEnabled: _alerts,
            knownIds: matches.map((p) => p.id).toList(),
          );
      if (_alerts && !kIsWeb) {
        final enabled = await ref
            .read(notificationServiceProvider)
            .requestPermission();
        if (!enabled && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Search saved. Enable notifications in Settings to receive alerts.',
              ),
            ),
          );
        }
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Could not save search: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final criteria = widget.filter.describe().map((c) => c.label).join(' · ');
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Save this search',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Name'),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 12),
            Text(
              [
                if (widget.radiusMiles != null)
                  'Within ${widget.radiusMiles} mi',
                if (widget.filter.query.isNotEmpty) widget.filter.query,
                if (criteria.isNotEmpty) criteria,
              ].join(' · '),
              style: TextStyle(color: context.palette.textSecondary),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Alert me to new matches'),
              value: _alerts,
              onChanged: (v) => setState(() => _alerts = v),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                onPressed: _saving ? null : _save,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
