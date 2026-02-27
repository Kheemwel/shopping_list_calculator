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
        margin: const EdgeInsets.symmetric(vertical: kSpaceXS),
        decoration: BoxDecoration(
          color: theme.colorScheme.error.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 24),
      ),
      child: AestheticContainer(
        onLongPress: onLongPress,
        padding: const EdgeInsets.symmetric(
          horizontal: kSpaceMD,
          vertical: kSpaceSM,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(kSpaceXS),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(
                  alpha: 0.2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(item.emoji, style: const TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: kSpaceMD),
            Expanded(
              child: Text(
                item.name,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              '$currencyUnit ${item.price.toStringAsFixed(2)}',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
