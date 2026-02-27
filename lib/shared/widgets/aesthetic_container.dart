import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';
import 'package:shopping_list_calculator/core/theme/app_theme.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/state/app_preferences_notifier.dart';

class AestheticContainer extends ConsumerWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BorderRadius? borderRadius;

  const AestheticContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.onTap,
    this.onLongPress,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bRadius = borderRadius ?? BorderRadius.circular(16);

    if (prefs.aestheticStyle == AestheticStyle.glassmorphism) {
      return Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          borderRadius: bRadius,
          border: Border.all(
            color: kGlassBorderColor,
            width: kGlassBorderWidth,
          ),
        ),
        child: ClipRRect(
          borderRadius: bRadius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: kGlassBlur, sigmaY: kGlassBlur),
            child: Material(
              color: theme.colorScheme.surface.withOpacity(kGlassOpacity),
              child: InkWell(
                onTap: onTap,
                onLongPress: onLongPress,
                child: Padding(
                  padding: padding ?? EdgeInsets.zero,
                  child: child,
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      // Neumorphism
      final bgColor = isDark ? kNeuDarkBg : kNeuLightBg;
      final shadowLight = isDark ? kNeuDarkShadowLight : kNeuShadowLight;
      final shadowDark = isDark ? kNeuDarkShadowDark : kNeuShadowDark;

      return Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: bRadius,
          boxShadow: [
            BoxShadow(
              color: shadowLight,
              offset: const Offset(-5, -5),
              blurRadius: kNeuBlurRadius,
              spreadRadius: kNeuSpreadRadius,
            ),
            BoxShadow(
              color: shadowDark,
              offset: const Offset(5, 5),
              blurRadius: kNeuBlurRadius,
              spreadRadius: kNeuSpreadRadius,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: bRadius,
            onTap: onTap,
            onLongPress: onLongPress,
            child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
          ),
        ),
      );
    }
  }
}
