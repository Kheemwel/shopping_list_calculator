import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shopping_list_calculator/features/items/data/repositories_impl/item_repo_impl.dart';
import 'package:shopping_list_calculator/features/items/domain/entities/shopping_item.dart';
import 'package:shopping_list_calculator/shared/providers/objectbox_provider.dart';

part 'items_notifier.g.dart';

@riverpod
class ListItems extends _$ListItems {
  late final ItemRepoImpl _repo;

  @override
  Stream<List<ShoppingItem>> build(int listId) {
    final store = ref.watch(objectboxStoreProvider).requireValue;
    _repo = ItemRepoImpl(store);
    return _repo.watchByListId(listId);
  }

  Future<void> addItem({
    required String name,
    required String emoji,
    required double price,
  }) async {
    final item = ShoppingItem(
      id: 0,
      name: name,
      emoji: emoji,
      price: price,
      createdAt: DateTime.now(),
      shoppingListId: listId,
    );
    await _repo.insert(item);
  }

  Future<void> updateItem(ShoppingItem item) async {
    await _repo.update(item);
  }

  Future<void> deleteItem(int id) async {
    await _repo.delete(id);
  }
}

@riverpod
double listTotal(Ref ref, int listId) {
  final itemsAsync = ref.watch(listItemsProvider(listId));
  return itemsAsync.maybeWhen(
    data: (items) => items.fold(0.0, (sum, item) => sum + item.price),
    orElse: () => 0.0,
  );
}
