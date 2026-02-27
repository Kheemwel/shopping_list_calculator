import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/core/theme/app_theme.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/state/app_preferences_notifier.dart';
import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class AppearanceSettingsSheet extends ConsumerWidget {
  const AppearanceSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final theme = Theme.of(context);

    return AestheticContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: kSpaceLG,
        vertical: kSpaceMD,
      ),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.3,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: kSpaceMD),
            Row(
              children: [
                const Icon(Icons.palette_outlined),
                const SizedBox(width: kSpaceSM),
                Text(
                  'Appearance',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: kSpaceLG),
            Text('Theme Mode', style: theme.textTheme.labelLarge),
            const SizedBox(height: kSpaceSM),
            Row(
              children: [
                _buildToggleOption<ThemeMode>(
                  ref: ref,
                  value: ThemeMode.light,
                  selectedValue: prefs.themeMode,
                  label: 'Light',
                  icon: Icons.light_mode_outlined,
                  onTap: (v) =>
                      ref.read(appPreferencesProvider.notifier).setThemeMode(v),
                ),
                const SizedBox(width: kSpaceMD),
                _buildToggleOption<ThemeMode>(
                  ref: ref,
                  value: ThemeMode.dark,
                  selectedValue: prefs.themeMode,
                  label: 'Dark',
                  icon: Icons.dark_mode_outlined,
                  onTap: (v) =>
                      ref.read(appPreferencesProvider.notifier).setThemeMode(v),
                ),
              ],
            ),
            const SizedBox(height: kSpaceLG),
            Text('Aesthetic Style', style: theme.textTheme.labelLarge),
            const SizedBox(height: kSpaceSM),
            Row(
              children: [
                _buildToggleOption<AestheticStyle>(
                  ref: ref,
                  value: AestheticStyle.glassmorphism,
                  selectedValue: prefs.aestheticStyle,
                  label: 'Glass',
                  icon: Icons.auto_awesome_outlined,
                  onTap: (v) => ref
                      .read(appPreferencesProvider.notifier)
                      .setAestheticStyle(v),
                ),
                const SizedBox(width: kSpaceSM),
                _buildToggleOption<AestheticStyle>(
                  ref: ref,
                  value: AestheticStyle.neumorphism,
                  selectedValue: prefs.aestheticStyle,
                  label: 'Neu',
                  icon: Icons.layers_outlined,
                  onTap: (v) => ref
                      .read(appPreferencesProvider.notifier)
                      .setAestheticStyle(v),
                ),
                const SizedBox(width: kSpaceSM),
                _buildToggleOption<AestheticStyle>(
                  ref: ref,
                  value: AestheticStyle.material,
                  selectedValue: prefs.aestheticStyle,
                  label: 'Pure',
                  icon: Icons.blur_off_outlined,
                  onTap: (v) => ref
                      .read(appPreferencesProvider.notifier)
                      .setAestheticStyle(v),
                ),
              ],
            ),
            const SizedBox(height: kSpaceLG),
            Text('Color Scheme', style: theme.textTheme.labelLarge),
            const SizedBox(height: kSpaceSM),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 8),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 70,
                mainAxisSpacing: kSpaceSM,
                crossAxisSpacing: kSpaceSM,
                childAspectRatio: 1,
              ),
              itemCount: AppTheme.colorSchemes.length,
              itemBuilder: (context, index) {
                final id = AppTheme.colorSchemes.keys.elementAt(index);
                final scheme = AppTheme.colorSchemes[id]!;
                final isSelected = prefs.colorSchemeId == id;

                return GestureDetector(
                  onTap: () => ref
                      .read(appPreferencesProvider.notifier)
                      .setColorScheme(id),
                  child: AestheticContainer(
                    borderRadius: BorderRadius.circular(27),
                    padding: EdgeInsets.zero,
                    child: Center(
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: scheme.secondary != null
                              ? LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [scheme.primary, scheme.secondary!],
                                )
                              : null,
                          color: scheme.secondary == null
                              ? scheme.primary
                              : null,
                        ),
                        child: isSelected
                            ? Icon(
                                Icons.check,
                                color: scheme.primary.computeLuminance() > 0.5
                                    ? Colors.black
                                    : Colors.white,
                                size: 20,
                              )
                            : null,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: kSpaceSM),
            Text(
              AppTheme.colorSchemes[prefs.colorSchemeId]?.name ?? '',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: kSpaceXL),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleOption<T>({
    required WidgetRef ref,
    required T value,
    required T selectedValue,
    required String label,
    required IconData icon,
    required Function(T) onTap,
  }) {
    final isSelected = value == selectedValue;
    final theme = Theme.of(ref.context);

    return Expanded(
      child: AestheticContainer(
        onTap: () => onTap(value),
        borderRadius: BorderRadius.circular(16),
        padding: const EdgeInsets.symmetric(vertical: kSpaceMD),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            const SizedBox(height: kSpaceXS),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.bold : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
