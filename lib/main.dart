import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/objectbox.g.dart';
import 'package:shopping_list_calculator/core/theme/app_theme.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/state/app_preferences_notifier.dart';
import 'package:shopping_list_calculator/shared/providers/objectbox_provider.dart';
import 'package:shopping_list_calculator/shared/providers/router_provider.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Open the ObjectBox store once before the app starts.
  // We use path_provider to ensure the directory exists and is accessible.
  final docsDir = await getApplicationSupportDirectory();
  final storeDir = p.join(docsDir.path, 'shopping_list_calculator_db');
  final store = await openStore(directory: storeDir);

  runApp(
    ProviderScope(
      overrides: [
        objectboxStoreProvider.overrideWithValue(AsyncValue.data(store)),
      ],
      child: const ShoppingListApp(),
    ),
  );
}

class ShoppingListApp extends ConsumerWidget {
  const ShoppingListApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Shopping List Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.getTheme(prefs.colorSchemeId, Brightness.light),
      darkTheme: AppTheme.getTheme(prefs.colorSchemeId, Brightness.dark),
      themeMode: prefs.themeMode,
      routerConfig: router,
    );
  }
}
