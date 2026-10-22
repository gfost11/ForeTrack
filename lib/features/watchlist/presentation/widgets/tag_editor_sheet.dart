import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/app_chips.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../data/watchlist_repository.dart';

class TagEditorSheet extends StatefulWidget {
  const TagEditorSheet({super.key, required this.initial});

  final List<String> initial;

  @override
  State<TagEditorSheet> createState() => _TagEditorSheetState();
}

class _TagEditorSheetState extends State<TagEditorSheet> {
  late final Set<String> _tags = widget.initial.toSet();
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _addCustom() {
    final tag = _input.text.trim();
    if (tag.isEmpty || tag.length > 32) return;
    setState(() => _tags.add(tag));
    _input.clear();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.gutter,
      AppSpacing.lg,
      AppSpacing.gutter,
      MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Edit tags', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final tag in {...WatchlistRepository.suggestedTags, ..._tags})
              AppFilterChip(
                label: tag,
                selected: _tags.contains(tag),
                onSelected: (selected) => setState(() {
                  if (selected) {
                    _tags.add(tag);
                  } else {
                    _tags.remove(tag);
                  }
                }),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _input,
                maxLength: 32,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _addCustom(),
                decoration: const InputDecoration(hintText: 'Custom tag'),
              ),
            ),
            IconButton(
              tooltip: 'Add custom tag',
              onPressed: _addCustom,
              icon: const Icon(AppIcons.add),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        FilledButton(
          onPressed: () => Navigator.pop(context, _tags.toList()),
          child: const Text('Save tags'),
        ),
      ],
    ),
  );
}
