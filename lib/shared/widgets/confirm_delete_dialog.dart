import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';

class ConfirmDeleteDialog extends StatelessWidget {
  final String title;
  final String content;

  const ConfirmDeleteDialog({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AestheticDialog(
      title: Text(title),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        AestheticContainer(
          padding: const EdgeInsets.symmetric(
            horizontal: kSpaceLG,
            vertical: kSpaceSM,
          ),
          borderRadius: BorderRadius.circular(12),
          onTap: () => Navigator.pop(context, true),
          child: Text(
            'Delete',
            style: TextStyle(
              color: theme.colorScheme.error,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
      child: Text(content),
    );
  }
}
