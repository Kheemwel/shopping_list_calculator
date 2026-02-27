import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/shared/widgets/emoji_selector.dart';

import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class AddItemDialog extends StatefulWidget {
  const AddItemDialog({super.key});

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  final _formKey = GlobalKey<FormState>();
  String _emoji = '📦';
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AestheticDialog(
      title: const Text('Add Item'),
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
                'price': double.parse(_priceController.text),
              });
            }
          },
          child: Text(
            'Save',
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
                    decoration: const InputDecoration(labelText: 'Item Name'),
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Required' : null,
                    maxLength: 40,
                  ),
                ),
              ],
            ),
            const SizedBox(height: kSpaceMD),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: 'Price'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Required';
                if (double.tryParse(value) == null) return 'Invalid price';
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}
