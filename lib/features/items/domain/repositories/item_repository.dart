import 'package:shopping_list_calculator/features/items/domain/entities/shopping_item.dart';

abstract class ItemRepository {
  Stream<List<ShoppingItem>> watchByListId(int listId);
  Future<int> insert(ShoppingItem item);
  Future<void> delete(int id);
  Future<void> update(ShoppingItem item);
}
