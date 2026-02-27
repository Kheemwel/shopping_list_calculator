import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';
import 'package:shopping_list_calculator/features/preferences/data/models/app_preferences_model.dart';
import 'package:shopping_list_calculator/features/preferences/domain/entities/app_preferences.dart';
import 'package:shopping_list_calculator/features/preferences/domain/repositories/app_preferences_repository.dart';
import 'package:shopping_list_calculator/objectbox.g.dart';

class AppPreferencesRepoImpl implements AppPreferencesRepository {
  final Box<AppPreferencesModel> _box;

  AppPreferencesRepoImpl(Store store) : _box = store.box<AppPreferencesModel>();

  @override
  AppPreferences get() {
    final model = _box.get(1) ?? AppPreferencesModel();
    if (_box.get(1) == null) {
      _box.put(model);
    }
    return _toEntity(model);
  }

  @override
  Future<void> update(AppPreferences preferences) async {
    _box.put(_toModel(preferences));
  }

  AppPreferences _toEntity(AppPreferencesModel model) {
    return AppPreferences(
      themeMode: ThemeMode.values[model.themeModeIndex],
      aestheticStyle: AestheticStyle.values[model.aestheticStyleIndex],
      colorSchemeId: model.colorSchemeId,
    );
  }

  AppPreferencesModel _toModel(AppPreferences entity) {
    return AppPreferencesModel(
      id: 1,
      themeModeIndex: entity.themeMode.index,
      aestheticStyleIndex: entity.aestheticStyle.index,
      colorSchemeId: entity.colorSchemeId,
    );
  }
}
