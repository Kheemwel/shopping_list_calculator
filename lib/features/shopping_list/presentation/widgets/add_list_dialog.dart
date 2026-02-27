import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/shared/widgets/emoji_selector.dart';
import 'package:shopping_list_calculator/shared/widgets/unit_selector.dart';

class AddListDialog extends StatefulWidget {
  const AddListDialog({super.key});

  @override
  State<AddListDialog> createState() => _AddListDialogState();
}

class _AddListDialogState extends State<AddListDialog> {
  final _formKey = GlobalKey<FormState>();
  String _emoji = '🛒';
  String _currencyUnit = '₱';
  final _nameController = TextEditingController();
  final _budgetController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('Add Shopping List'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      final emoji = await Navigator.push<String>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EmojiSelector(),
                        ),
                      );
                      if (emoji != null) setState(() => _emoji = emoji);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(kSpaceMD),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer.withOpacity(
                          0.3,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(_emoji, style: const TextStyle(fontSize: 32)),
                    ),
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
                        if (double.tryParse(value) == null)
                          return 'Invalid number';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: kSpaceMD),
                  GestureDetector(
                    onTap: () async {
                      final unit = await showModalBottomSheet<String>(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => const UnitSelector(),
                      );
                      if (unit != null) setState(() => _currencyUnit = unit);
                    },
                    child: Chip(label: Text(_currencyUnit)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, {
                'name': _nameController.text,
                'emoji': _emoji,
                'budget': double.parse(_budgetController.text),
                'currencyUnit': _currencyUnit,
              });
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
