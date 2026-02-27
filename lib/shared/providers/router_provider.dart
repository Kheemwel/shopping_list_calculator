import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shopping_list_calculator/features/items/presentation/pages/shopping_list_screen.dart';
import 'package:shopping_list_calculator/features/shopping_list/presentation/pages/home_screen.dart';

part 'router_provider.g.dart';

@riverpod
GoRouter router(Ref ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/list/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ShoppingListScreen(listId: id);
        },
      ),
    ],
  );
}
