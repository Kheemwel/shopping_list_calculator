import 'package:shopping_list_calculator/features/shopping_list/domain/entities/shopping_list.dart';

abstract class ShoppingListRepository {
  Stream<List<ShoppingList>> watchAll();
  Future<int> insert(ShoppingList list);
  Future<void> delete(int id);
}
