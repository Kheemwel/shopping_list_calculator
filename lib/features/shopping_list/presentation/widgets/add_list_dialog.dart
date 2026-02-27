import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/features/shopping_list/domain/entities/shopping_list.dart';
import 'package:shopping_list_calculator/shared/widgets/emoji_selector.dart';
import 'package:shopping_list_calculator/shared/widgets/unit_selector.dart';

import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class AddListDialog extends StatefulWidget {
  final ShoppingList? list;
  const AddListDialog({super.key, this.list});

  @override
  State<AddListDialog> createState() => _AddListDialogState();
}

class _AddListDialogState extends State<AddListDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _emoji;
  late String _currencyUnit;
  late final TextEditingController _nameController;
  late final TextEditingController _budgetController;

  @override
  void initState() {
    super.initState();
    _emoji = widget.list?.emoji ?? '🛒';
    _currencyUnit = widget.list?.currencyUnit ?? '₱';
    _nameController = TextEditingController(text: widget.list?.name);
    _budgetController = TextEditingController(
      text: widget.list?.budget.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AestheticDialog(
      title: Text(
        widget.list == null ? 'Add Shopping List' : 'Edit Shopping List',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        AestheticContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: kSpaceLG,
            vertical: kSpaceSM,
          ),
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, {
                'name': _nameController.text,
                'emoji': _emoji,
                'budget': double.parse(_budgetController.text),
                'currencyUnit': _currencyUnit,
              });
            }
          },
          child: Text(
            widget.list == null ? 'Save' : 'Update',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                AestheticContainer(
                  padding: const EdgeInsets.all(kSpaceMD),
                  borderRadius: BorderRadius.circular(16),
                  onTap: () async {
                    final emoji = await Navigator.push<String>(
                      context,
                      MaterialPageRoute(builder: (_) => const EmojiSelector()),
                    );
                    if (emoji != null) setState(() => _emoji = emoji);
                  },
                  child: Text(_emoji, style: const TextStyle(fontSize: 32)),
                ),
                const SizedBox(width: kSpaceMD),
                Expanded(
                  child: TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'List Name',
                      hintText: 'e.g. Weekly Groceries',
                    ),
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Required' : null,
                    maxLength: 40,
                  ),
                ),
              ],
            ),
            const SizedBox(height: kSpaceMD),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _budgetController,
                    decoration: const InputDecoration(labelText: 'Budget'),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Required';
                      if (double.tryParse(value) == null) {
                        return 'Invalid number';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: kSpaceMD),
                GestureDetector(
                  onTap: () async {
                    final unit = await showModalBottomSheet<String>(
                      context: context,
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      isScrollControlled: true,
                      builder: (_) => const UnitSelector(),
                    );
                    if (unit != null) setState(() => _currencyUnit = unit);
                  },
                  child: AestheticContainer(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kSpaceMD,
                      vertical: kSpaceSM,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    child: Text(
                      _currencyUnit,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
