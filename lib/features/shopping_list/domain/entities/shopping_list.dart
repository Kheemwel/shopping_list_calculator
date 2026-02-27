import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_list.freezed.dart';

@freezed
abstract class ShoppingList with _$ShoppingList {
  const factory ShoppingList({
    required int id,
    required String name,
    required String emoji,
    required double budget,
    required String currencyUnit,
    required DateTime createdAt,
  }) = _ShoppingList;
}
