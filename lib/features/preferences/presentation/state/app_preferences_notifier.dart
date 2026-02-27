import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';
import 'package:shopping_list_calculator/features/preferences/data/repositories_impl/app_preferences_repo_impl.dart';
import 'package:shopping_list_calculator/features/preferences/domain/entities/app_preferences.dart';
import 'package:shopping_list_calculator/shared/providers/objectbox_provider.dart';

part 'app_preferences_notifier.g.dart';

@riverpod
class AppPreferencesNotifier extends _$AppPreferencesNotifier {
  late final AppPreferencesRepoImpl _repo;

  @override
  AppPreferences build() {
    final store = ref.watch(objectboxStoreProvider).requireValue;
    _repo = AppPreferencesRepoImpl(store);
    return _repo.get();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final newState = state.copyWith(themeMode: mode);
    state = newState;
    await _repo.update(newState);
  }

  Future<void> setAestheticStyle(AestheticStyle style) async {
    final newState = state.copyWith(aestheticStyle: style);
    state = newState;
    await _repo.update(newState);
  }

  Future<void> setColorScheme(int schemeId) async {
    final newState = state.copyWith(colorSchemeId: schemeId);
    state = newState;
    await _repo.update(newState);
  }

  Future<void> toggleThemeMode() async {
    final newMode = state.themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    await setThemeMode(newMode);
  }

  Future<void> toggleAestheticStyle() async {
    final nextStyle = switch (state.aestheticStyle) {
      AestheticStyle.glassmorphism => AestheticStyle.neumorphism,
      AestheticStyle.neumorphism => AestheticStyle.material,
      AestheticStyle.material => AestheticStyle.glassmorphism,
    };
    await setAestheticStyle(nextStyle);
  }
}
