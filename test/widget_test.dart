import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: ShoppingListApp()));

    // Basic check to see if the app title is present
    expect(find.text('🛒 My Shopping Lists'), findsOneWidget);
  });
}
