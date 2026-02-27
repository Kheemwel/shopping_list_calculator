import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/features/items/domain/entities/shopping_item.dart';
import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class ItemCard extends StatelessWidget {
  final ShoppingItem item;
  final String currencyUnit;
  final VoidCallback onLongPress;
  final VoidCallback onDelete;

  const ItemCard({
    super.key,
    required this.item,
    required this.currencyUnit,
    required this.onLongPress,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dismissible(
      key: Key('item_${item.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: kSpaceLG),
        decoration: BoxDecoration(
          color: theme.colorScheme.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: AestheticContainer(
        onLongPress: onLongPress,
        padding: const EdgeInsets.symmetric(
          horizontal: kSpaceMD,
          vertical: kSpaceSM,
        ),
        child: Row(
          children: [
            Text(item.emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: kSpaceMD),
            Expanded(
              child: Text(item.name, style: theme.textTheme.titleMedium),
            ),
            Text(
              '$currencyUnit ${item.price.toStringAsFixed(2)}',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
