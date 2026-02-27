import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shopping_list_calculator/objectbox.g.dart';

part 'objectbox_provider.g.dart';

@Riverpod(keepAlive: true)
Future<Store> objectboxStore(Ref ref) async {
  final docsDir = await getApplicationSupportDirectory();
  final storeDir = p.join(docsDir.path, 'shopping_list_calculator_db');
  final store = await openStore(directory: storeDir);
  ref.onDispose(store.close);
  return store;
}
