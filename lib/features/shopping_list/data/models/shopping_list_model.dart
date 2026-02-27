import 'package:objectbox/objectbox.dart';
import 'package:shopping_list_calculator/features/items/data/models/item_model.dart';

@Entity()
class ShoppingListModel {
  @Id()
  int id;

  String name;
  String emoji;
  double budget;
  String currencyUnit;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  @Backlink('shoppingList')
  final items = ToMany<ShoppingItemModel>();

  ShoppingListModel({
    this.id = 0,
    required this.name,
    required this.emoji,
    required this.budget,
    required this.currencyUnit,
    required this.createdAt,
  });
}
