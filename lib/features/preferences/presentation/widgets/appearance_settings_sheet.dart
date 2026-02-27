import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/core/theme/app_theme.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/state/app_preferences_notifier.dart';

class AppearanceSettingsSheet extends ConsumerWidget {
  const AppearanceSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: kSpaceLG,
        vertical: kSpaceMD,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: kSpaceMD),
          Row(
            children: [
              const Icon(Icons.palette_outlined),
              const SizedBox(width: kSpaceSM),
              Text('Appearance', style: theme.textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: kSpaceLG),
          Text('Theme Mode', style: theme.textTheme.labelLarge),
          const SizedBox(height: kSpaceSM),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.light,
                label: Text('Light'),
                icon: Icon(Icons.light_mode),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text('Dark'),
                icon: Icon(Icons.dark_mode),
              ),
            ],
            selected: {prefs.themeMode},
            onSelectionChanged: (set) => ref
                .read(appPreferencesProvider.notifier)
                .setThemeMode(set.first),
            showSelectedIcon: false,
          ),
          const SizedBox(height: kSpaceLG),
          Text('Aesthetic Style', style: theme.textTheme.labelLarge),
          const SizedBox(height: kSpaceSM),
          SegmentedButton<AestheticStyle>(
            segments: const [
              ButtonSegment(
                value: AestheticStyle.glassmorphism,
                label: Text('Glassmorphism'),
                icon: Icon(Icons.auto_awesome),
              ),
              ButtonSegment(
                value: AestheticStyle.neumorphism,
                label: Text('Neumorphism'),
                icon: Icon(Icons.layers),
              ),
            ],
            selected: {prefs.aestheticStyle},
            onSelectionChanged: (set) => ref
                .read(appPreferencesProvider.notifier)
                .setAestheticStyle(set.first),
            showSelectedIcon: false,
          ),
          const SizedBox(height: kSpaceLG),
          Text('Color Scheme', style: theme.textTheme.labelLarge),
          const SizedBox(height: kSpaceSM),
          SizedBox(
            height: 50,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: AppTheme.colorSchemes.length,
              separatorBuilder: (_, __) => const SizedBox(width: kSpaceSM),
              itemBuilder: (context, index) {
                final id = AppTheme.colorSchemes.keys.elementAt(index);
                final scheme = AppTheme.colorSchemes[id]!;
                final isSelected = prefs.colorSchemeId == id;

                return GestureDetector(
                  onTap: () => ref
                      .read(appPreferencesProvider.notifier)
                      .setColorScheme(id),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(
                              color: theme.colorScheme.onSurface,
                              width: 2,
                            )
                          : null,
                      boxShadow: [
                        if (scheme.secondary != null)
                          BoxShadow(
                            color: scheme.secondary!,
                            offset: const Offset(2, 2),
                            blurRadius: 4,
                          ),
                      ],
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: kSpaceSM),
          Text(
            AppTheme.colorSchemes[prefs.colorSchemeId]?.name ?? '',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: kSpaceXL),
        ],
      ),
    );
  }
}
