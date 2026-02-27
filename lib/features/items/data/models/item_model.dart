import 'package:objectbox/objectbox.dart';
import 'package:shopping_list_calculator/features/shopping_list/data/models/shopping_list_model.dart';

@Entity()
class ShoppingItemModel {
  @Id()
  int id;

  String name;
  String emoji;
  double price;

  @Property(type: PropertyType.date)
  DateTime createdAt;

  final shoppingList = ToOne<ShoppingListModel>();

  ShoppingItemModel({
    this.id = 0,
    required this.name,
    required this.emoji,
    required this.price,
    required this.createdAt,
  });
}
