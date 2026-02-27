import 'package:shopping_list_calculator/features/shopping_list/data/models/shopping_list_model.dart';
import 'package:shopping_list_calculator/features/shopping_list/domain/entities/shopping_list.dart';
import 'package:shopping_list_calculator/features/shopping_list/domain/repositories/shopping_list_repository.dart';
import 'package:shopping_list_calculator/objectbox.g.dart';

class ShoppingListRepoImpl implements ShoppingListRepository {
  final Box<ShoppingListModel> _box;

  ShoppingListRepoImpl(Store store) : _box = store.box<ShoppingListModel>();

  @override
  Stream<List<ShoppingList>> watchAll() {
    return _box
        .query()
        .order(ShoppingListModel_.createdAt, flags: Order.descending)
        .watch(triggerImmediately: true)
        .map((query) => query.find().map(_toEntity).toList());
  }

  @override
  Future<int> insert(ShoppingList list) async {
    return _box.put(_toModel(list));
  }

  @override
  Future<void> delete(int id) async {
    _box.remove(id);
  }

  ShoppingList _toEntity(ShoppingListModel model) {
    return ShoppingList(
      id: model.id,
      name: model.name,
      emoji: model.emoji,
      budget: model.budget,
      currencyUnit: model.currencyUnit,
      createdAt: model.createdAt,
    );
  }

  ShoppingListModel _toModel(ShoppingList entity) {
    return ShoppingListModel(
      id: entity.id,
      name: entity.name,
      emoji: entity.emoji,
      budget: entity.budget,
      currencyUnit: entity.currencyUnit,
      createdAt: entity.createdAt,
    );
  }
}
