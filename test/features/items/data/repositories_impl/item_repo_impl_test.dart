import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shopping_list_calculator/features/items/data/models/item_model.dart';
import 'package:shopping_list_calculator/features/items/data/repositories_impl/item_repo_impl.dart';
import 'package:shopping_list_calculator/features/items/domain/entities/shopping_item.dart';
import 'package:shopping_list_calculator/objectbox.g.dart';

// Mocking ObjectBox classes
class MockStore extends Mock implements Store {}

class MockBox<T> extends Mock implements Box<T> {}

void main() {
  late MockStore mockStore;
  late MockBox<ShoppingItemModel> mockItemBox;
  late ItemRepoImpl repository;

  setUpAll(() {
    // Register fallback for mocktail to handle custom types in 'any()'
    registerFallbackValue(
      ShoppingItemModel(
        name: '',
        emoji: '',
        price: 0,
        createdAt: DateTime.now(),
      ),
    );
  });

  setUp(() {
    mockStore = MockStore();
    mockItemBox = MockBox<ShoppingItemModel>();

    // Setup the mock store to return our mock box
    when(() => mockStore.box<ShoppingItemModel>()).thenReturn(mockItemBox);

    repository = ItemRepoImpl(mockStore);
  });

  group('ItemRepoImpl Mapping Tests', () {
    final now = DateTime.now();

    test('toModel should correctly map ShoppingItem to ShoppingItemModel', () {
      final entity = ShoppingItem(
        id: 1,
        name: 'Milk',
        emoji: '🥛',
        price: 2.5,
        createdAt: now,
        shoppingListId: 10,
      );

      final model = repository.toModel(entity);

      expect(model.id, 1);
      expect(model.name, 'Milk');
      expect(model.emoji, '🥛');
      expect(model.price, 2.5);
      expect(model.createdAt, now);
      // Note: Relation targetId is set in the repository methods (insert/update),
      // not in the toModel helper itself.
    });

    test('toEntity should correctly map ShoppingItemModel to ShoppingItem', () {
      final model = ShoppingItemModel(
        id: 1,
        name: 'Milk',
        emoji: '🥛',
        price: 2.5,
        createdAt: now,
      );
      model.shoppingList.targetId = 10;

      final entity = repository.toEntity(model);

      expect(entity.id, 1);
      expect(entity.name, 'Milk');
      expect(entity.emoji, '🥛');
      expect(entity.price, 2.5);
      expect(entity.createdAt, now);
      expect(entity.shoppingListId, 10);
    });
  });

  group('ItemRepoImpl Box Interaction Tests', () {
    final testItem = ShoppingItem(
      id: 0,
      name: 'Milk',
      emoji: '🥛',
      price: 2.5,
      createdAt: DateTime.now(),
      shoppingListId: 1,
    );

    test('insert should call box.put with correct mapped values', () async {
      // Arrange
      when(() => mockItemBox.put(any())).thenReturn(101);

      // Act
      final result = await repository.insert(testItem);

      // Assert
      expect(result, 101);
      verify(
        () => mockItemBox.put(
          any(
            that: isA<ShoppingItemModel>()
                .having((m) => m.name, 'name', 'Milk')
                .having((m) => m.price, 'price', 2.5)
                .having((m) => m.shoppingList.targetId, 'shoppingListId', 1),
          ),
        ),
      ).called(1);
    });

    test('delete should call box.remove with correct id', () async {
      // Arrange
      when(() => mockItemBox.remove(any())).thenReturn(true);

      // Act
      await repository.delete(101);

      // Assert
      verify(() => mockItemBox.remove(101)).called(1);
    });

    test('update should call box.put with correct mapped values', () async {
      // Arrange
      when(() => mockItemBox.put(any())).thenReturn(101);

      // Act
      await repository.update(testItem.copyWith(id: 101, name: 'Eggs'));

      // Assert
      verify(
        () => mockItemBox.put(
          any(
            that: isA<ShoppingItemModel>()
                .having((m) => m.id, 'id', 101)
                .having((m) => m.name, 'name', 'Eggs')
                .having((m) => m.shoppingList.targetId, 'shoppingListId', 1),
          ),
        ),
      ).called(1);
    });
  });
}
