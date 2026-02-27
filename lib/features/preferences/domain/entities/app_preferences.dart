import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';

part 'app_preferences.freezed.dart';

@freezed
abstract class AppPreferences with _$AppPreferences {
  const factory AppPreferences({
    required ThemeMode themeMode,
    required AestheticStyle aestheticStyle,
    required int colorSchemeId,
  }) = _AppPreferences;
}
