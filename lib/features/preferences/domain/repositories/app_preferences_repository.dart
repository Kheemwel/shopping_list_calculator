import 'package:shopping_list_calculator/features/preferences/domain/entities/app_preferences.dart';

abstract class AppPreferencesRepository {
  AppPreferences get();
  Future<void> update(AppPreferences preferences);
}
