import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/features/shopping_list/presentation/state/shopping_list_notifier.dart';
import 'package:shopping_list_calculator/features/shopping_list/presentation/widgets/add_list_dialog.dart';
import 'package:shopping_list_calculator/features/items/presentation/state/items_notifier.dart';
import 'package:shopping_list_calculator/features/items/presentation/widgets/item_card.dart';
import 'package:shopping_list_calculator/features/items/presentation/widgets/add_item_dialog.dart';
import 'package:shopping_list_calculator/features/items/presentation/widgets/edit_item_dialog.dart';
import 'package:shopping_list_calculator/features/items/presentation/widgets/budget_summary_bar.dart';
import 'package:shopping_list_calculator/shared/widgets/confirm_delete_dialog.dart';
import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class ShoppingListScreen extends ConsumerWidget {
  final int listId;

  const ShoppingListScreen({super.key, required this.listId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listsAsync = ref.watch(shoppingListsProvider);
    final itemsAsync = ref.watch(listItemsProvider(listId));
    final totalSpent = ref.watch(listTotalProvider(listId));
    final theme = Theme.of(context);

    return listsAsync.when(
      data: (lists) {
        final currentList = lists.firstWhere((l) => l.id == listId);

        return AestheticScaffold(
          appBar: AppBar(
            title: Text('${currentList.emoji} ${currentList.name}'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () async {
                  final result = await showDialog<Map<String, dynamic>>(
                    context: context,
                    builder: (_) => AddListDialog(list: currentList),
                  );
                  if (result != null) {
                    ref
                        .read(shoppingListsProvider.notifier)
                        .updateList(
                          currentList.copyWith(
                            name: result['name'],
                            emoji: result['emoji'],
                            budget: result['budget'],
                            currencyUnit: result['currencyUnit'],
                          ),
                        );
                  }
                },
              ),
              const SizedBox(width: kSpaceSM),
            ],
          ),
          body: itemsAsync.when(
            data: (items) {
              if (items.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('📦', style: TextStyle(fontSize: 80)),
                      const SizedBox(height: kSpaceMD),
                      Text(
                        'Your list is empty.',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: kSpaceXS),
                      Text(
                        'Tap + to add items.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  kSpaceMD,
                  kSpaceMD,
                  kSpaceMD,
                  kSpaceLG * 5,
                ),
                itemCount: items.length,
                separatorBuilder: (_, index) =>
                    const SizedBox(height: kSpaceSM),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ItemCard(
                    item: item,
                    currencyUnit: currentList.currencyUnit,
                    onEdit: () async {
                      final updated = await showDialog<dynamic>(
                        context: context,
                        builder: (_) => EditItemDialog(item: item),
                      );
                      if (updated != null) {
                        ref
                            .read(listItemsProvider(listId).notifier)
                            .updateItem(updated);
                      }
                    },
                    onDelete: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (_) => const ConfirmDeleteDialog(
                          title: 'Delete Item?',
                          content: 'This action cannot be undone.',
                        ),
                      );
                      if (confirmed == true) {
                        ref
                            .read(listItemsProvider(listId).notifier)
                            .deleteItem(item.id);
                      }
                    },
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
          ),
          bottomNavigationBar: BudgetSummaryBar(
            budget: currentList.budget,
            spent: totalSpent,
            currencyUnit: currentList.currencyUnit,
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: AestheticContainer(
            width: 56,
            height: 56,
            borderRadius: BorderRadius.circular(16),
            onTap: () async {
              final result = await showDialog<Map<String, dynamic>>(
                context: context,
                builder: (_) => const AddItemDialog(),
              );
              if (result != null) {
                ref
                    .read(listItemsProvider(listId).notifier)
                    .addItem(
                      name: result['name'],
                      emoji: result['emoji'],
                      price: result['price'],
                    );
              }
            },
            child: Icon(Icons.add, color: theme.colorScheme.onPrimaryContainer),
          ),
        );
      },
      loading: () => const AestheticScaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) =>
          AestheticScaffold(body: Center(child: Text('Error: $err'))),
    );
  }
}
