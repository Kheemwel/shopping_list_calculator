import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_item.freezed.dart';

@freezed
abstract class ShoppingItem with _$ShoppingItem {
  const factory ShoppingItem({
    required int id,
    required String name,
    required String emoji,
    required double price,
    required DateTime createdAt,
    required int shoppingListId,
  }) = _ShoppingItem;
}
