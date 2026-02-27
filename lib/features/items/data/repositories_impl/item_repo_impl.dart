import 'package:meta/meta.dart';
import 'package:shopping_list_calculator/features/items/data/models/item_model.dart';
import 'package:shopping_list_calculator/features/items/domain/entities/shopping_item.dart';
import 'package:shopping_list_calculator/features/items/domain/repositories/item_repository.dart';
import 'package:shopping_list_calculator/objectbox.g.dart';

class ItemRepoImpl implements ItemRepository {
  final Box<ShoppingItemModel> _box;

  ItemRepoImpl(Store store) : _box = store.box<ShoppingItemModel>();

  @override
  Stream<List<ShoppingItem>> watchByListId(int listId) {
    return _box
        .query(ShoppingItemModel_.shoppingList.equals(listId))
        .order(ShoppingItemModel_.createdAt, flags: Order.descending)
        .watch(triggerImmediately: true)
        .map((query) => query.find().map(toEntity).toList());
  }

  @override
  Future<int> insert(ShoppingItem item) async {
    final model = toModel(item);
    model.shoppingList.targetId = item.shoppingListId;
    return _box.put(model);
  }

  @override
  Future<void> delete(int id) async {
    _box.remove(id);
  }

  @override
  Future<void> update(ShoppingItem item) async {
    final model = toModel(item);
    model.shoppingList.targetId = item.shoppingListId;
    _box.put(model);
  }

  @visibleForTesting
  ShoppingItem toEntity(ShoppingItemModel model) {
    return ShoppingItem(
      id: model.id,
      name: model.name,
      emoji: model.emoji,
      price: model.price,
      createdAt: model.createdAt,
      shoppingListId: model.shoppingList.targetId,
    );
  }

  @visibleForTesting
  ShoppingItemModel toModel(ShoppingItem entity) {
    return ShoppingItemModel(
      id: entity.id,
      name: entity.name,
      emoji: entity.emoji,
      price: entity.price,
      createdAt: entity.createdAt,
    );
  }
}
