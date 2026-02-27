import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shopping_list_calculator/features/shopping_list/data/repositories_impl/shopping_list_repo_impl.dart';
import 'package:shopping_list_calculator/features/shopping_list/domain/entities/shopping_list.dart';
import 'package:shopping_list_calculator/shared/providers/objectbox_provider.dart';

part 'shopping_list_notifier.g.dart';

@riverpod
class ShoppingLists extends _$ShoppingLists {
  late final ShoppingListRepoImpl _repo;

  @override
  Stream<List<ShoppingList>> build() {
    final store = ref.watch(objectboxStoreProvider).requireValue;
    _repo = ShoppingListRepoImpl(store);
    return _repo.watchAll();
  }

  Future<int> addList({
    required String name,
    required String emoji,
    required double budget,
    required String currencyUnit,
  }) async {
    final list = ShoppingList(
      id: 0,
      name: name,
      emoji: emoji,
      budget: budget,
      currencyUnit: currencyUnit,
      createdAt: DateTime.now(),
    );
    return await _repo.insert(list);
  }

  Future<void> deleteList(int id) async {
    await _repo.delete(id);
  }

  Future<void> updateList(ShoppingList list) async {
    await _repo.insert(list);
  }
}
