import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/core/utils/currency_presets.dart';

import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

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

    return AestheticContainer(
      padding: const EdgeInsets.all(kSpaceLG),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Currency',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: kSpaceMD),
          Wrap(
            spacing: kSpaceSM,
            runSpacing: kSpaceSM,
            children: kCurrencyPresets.map((unit) {
              return AestheticContainer(
                onTap: () => Navigator.pop(context, unit),
                padding: const EdgeInsets.symmetric(
                  horizontal: kSpaceMD,
                  vertical: kSpaceXS,
                ),
                borderRadius: BorderRadius.circular(12),
                child: Text(unit, style: theme.textTheme.bodyLarge),
              );
            }).toList(),
          ),
          const SizedBox(height: kSpaceLG),
          TextField(
            controller: _customController,
            decoration: InputDecoration(
              hintText: 'Type custom unit…',
              prefixIcon: const Icon(Icons.edit_outlined),
              suffixIcon: IconButton(
                icon: const Icon(Icons.check),
                onPressed: () {
                  if (_customController.text.isNotEmpty) {
                    Navigator.pop(context, _customController.text);
                  }
                },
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
