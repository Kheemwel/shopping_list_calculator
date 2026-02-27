import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/state/app_preferences_notifier.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/widgets/appearance_settings_sheet.dart';
import 'package:shopping_list_calculator/features/shopping_list/presentation/state/shopping_list_notifier.dart';
import 'package:shopping_list_calculator/features/shopping_list/presentation/widgets/add_list_dialog.dart';
import 'package:shopping_list_calculator/features/shopping_list/presentation/widgets/shopping_list_card.dart';
import 'package:shopping_list_calculator/features/items/presentation/state/items_notifier.dart';
import 'package:shopping_list_calculator/shared/widgets/confirm_delete_dialog.dart';
import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listsAsync = ref.watch(shoppingListsProvider);
    final theme = Theme.of(context);

    return AestheticScaffold(
      appBar: AppBar(
        title: const Text('🛒 My Shopping Lists'),
        actions: [
          IconButton(
            icon: Icon(
              ref.watch(appPreferencesProvider).themeMode == ThemeMode.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
            onPressed: () =>
                ref.read(appPreferencesProvider.notifier).toggleThemeMode(),
          ),
          IconButton(
            icon: const Icon(Icons.auto_awesome_outlined),
            onPressed: () => ref
                .read(appPreferencesProvider.notifier)
                .toggleAestheticStyle(),
          ),
          IconButton(
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              elevation: 0,
              isScrollControlled: true,
              builder: (_) => const AppearanceSettingsSheet(),
            ),
          ),
          const SizedBox(width: kSpaceSM),
        ],
      ),
      body: listsAsync.when(
        data: (lists) {
          if (lists.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🛒', style: TextStyle(fontSize: 80)),
                  const SizedBox(height: kSpaceMD),
                  Text(
                    'No lists yet.',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: kSpaceXS),
                  Text(
                    'Tap + to create your first list.',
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
              kSpaceLG * 4,
            ),
            itemCount: lists.length,
            separatorBuilder: (_, index) => const SizedBox(height: kSpaceMD),
            itemBuilder: (context, index) {
              final list = lists[index];
              final totalExpenses = ref.watch(listTotalProvider(list.id));

              return ShoppingListCard(
                list: list,
                totalExpenses: totalExpenses,
                onTap: () => context.push('/list/${list.id}'),
                onEdit: () async {
                  final result = await showDialog<Map<String, dynamic>>(
                    context: context,
                    builder: (_) => AddListDialog(list: list),
                  );
                  if (result != null) {
                    ref
                        .read(shoppingListsProvider.notifier)
                        .updateList(
                          list.copyWith(
                            name: result['name'],
                            emoji: result['emoji'],
                            budget: result['budget'],
                            currencyUnit: result['currencyUnit'],
                          ),
                        );
                  }
                },
                onDelete: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (_) => const ConfirmDeleteDialog(
                      title: 'Delete List?',
                      content:
                          'All items in this list will be permanently removed.',
                    ),
                  );
                  if (confirmed == true) {
                    ref
                        .read(shoppingListsProvider.notifier)
                        .deleteList(list.id);
                  }
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: AestheticContainer(
        width: 64,
        height: 64,
        borderRadius: BorderRadius.circular(20),
        onTap: () async {
          final result = await showDialog<Map<String, dynamic>>(
            context: context,
            builder: (_) => const AddListDialog(),
          );
          if (result != null) {
            final id = await ref
                .read(shoppingListsProvider.notifier)
                .addList(
                  name: result['name'],
                  emoji: result['emoji'],
                  budget: result['budget'],
                  currencyUnit: result['currencyUnit'],
                );
            if (context.mounted) {
              context.push('/list/$id');
            }
          }
        },
        child: Icon(
          Icons.add,
          color: theme.colorScheme.onPrimaryContainer,
          size: 32,
        ),
      ),
    );
  }
}
