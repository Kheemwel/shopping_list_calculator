import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/core/utils/currency_presets.dart';

class UnitSelector extends StatefulWidget {
  const UnitSelector({super.key});

  @override
  State<UnitSelector> createState() => _UnitSelectorState();
}

class _UnitSelectorState extends State<UnitSelector> {
  final _customController = TextEditingController();

  @override
  void dispose() {
    _customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(kSpaceLG),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Currency', style: theme.textTheme.titleLarge),
          const SizedBox(height: kSpaceMD),
          Wrap(
            spacing: kSpaceSM,
            runSpacing: kSpaceSM,
            children: kCurrencyPresets.map((unit) {
              return ChoiceChip(
                label: Text(unit),
                selected: false,
                onSelected: (_) => Navigator.pop(context, unit),
              );
            }).toList(),
          ),
          const SizedBox(height: kSpaceLG),
          TextField(
            controller: _customController,
            decoration: InputDecoration(
              hintText: 'Type custom unit…',
              prefixIcon: const Icon(Icons.edit),
              suffixIcon: IconButton(
                icon: const Icon(Icons.check),
                onPressed: () {
                  if (_customController.text.isNotEmpty) {
                    Navigator.pop(context, _customController.text);
                  }
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onSubmitted: (value) {
              if (value.isNotEmpty) {
                Navigator.pop(context, value);
              }
            },
          ),
          const SizedBox(height: kSpaceXL),
        ],
      ),
    );
  }
}
