import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/deal_calculator.dart';
import '../../domain/property.dart';

/// An estimate only; edits never change the underlying property record.
class DealCalculatorCard extends StatefulWidget {
  const DealCalculatorCard({super.key, required this.property});

  final Property property;

  @override
  State<DealCalculatorCard> createState() => _DealCalculatorCardState();
}

class _DealCalculatorCardState extends State<DealCalculatorCard> {
  late final List<TextEditingController> _fields;
  late final List<FocusNode> _focus;

  @override
  void initState() {
    super.initState();
    final suggested = DealInputs.suggestedFor(widget.property);
    _fields = [
      TextEditingController(text: Formatters.number(suggested.purchasePrice)),
      TextEditingController(text: Formatters.number(suggested.repairEstimate)),
      TextEditingController(text: Formatters.number(suggested.arv)),
    ];
    _focus = List.generate(3, (index) {
      final node = FocusNode();
      node.addListener(() {
        if (!node.hasFocus) {
          final formatted = Formatters.number(_amount(index));
          _fields[index].value = TextEditingValue(
            text: formatted,
            selection: TextSelection.collapsed(offset: formatted.length),
          );
        }
      });
      return node;
    });
  }

  int _amount(int index) =>
      int.tryParse(_fields[index].text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  @override
  void dispose() {
    for (final controller in _fields) {
      controller.dispose();
    }
    for (final node in _focus) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final result = DealCalculator.calculate(
      DealInputs(
        purchasePrice: _amount(0),
        repairEstimate: _amount(1),
        arv: _amount(2),
      ),
    );
    final profitColor = result.profit >= 0 ? palette.accent : palette.danger;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick deal calculator',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Rough estimate before financing, taxes, and holding costs.',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: palette.textSecondary),
          ),
          const SizedBox(height: AppSpacing.lg),
          for (var index = 0; index < 3; index++) ...[
            TextField(
              key: Key('deal-input-$index'),
              controller: _fields[index],
              focusNode: _focus[index],
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: const [
                  'Purchase price',
                  'Repair estimate',
                  'After-repair value',
                ][index],
                prefixText: r'$',
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xl,
            runSpacing: AppSpacing.md,
            children: [
              _Metric(
                'Estimated profit',
                Formatters.moneyFull(result.profit),
                profitColor,
              ),
              _Metric(
                'ROI',
                Formatters.percent(result.roiPercent, digits: 1),
                profitColor,
              ),
              _Metric(
                '70% rule max offer',
                Formatters.moneyFull(result.maxOffer70),
                palette.textPrimary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.label, this.value, this.color);
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.labelMedium),
      Text(
        value,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: color, fontWeight: FontWeight.w700),
      ),
    ],
  );
}
