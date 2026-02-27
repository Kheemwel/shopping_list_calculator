import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_list_calculator/core/enums/aesthetic_style.dart';
import 'package:shopping_list_calculator/core/theme/app_theme.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/features/preferences/presentation/state/app_preferences_notifier.dart';

class AestheticScaffold extends ConsumerWidget {
  final Widget? body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;

  const AestheticScaffold({
    super.key,
    this.body,
    this.appBar,
    this.floatingActionButton,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (prefs.aestheticStyle == AestheticStyle.glassmorphism) {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: appBar,
        body: Stack(
          children: [
            // Rich Gradient Background for Glass
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.colorScheme.primary.withValues(
                      alpha: isDark ? 0.4 : 0.25,
                    ),
                    isDark ? const Color(0xFF0F1115) : Colors.white,
                    theme.colorScheme.secondary.withValues(
                      alpha: isDark ? 0.3 : 0.15,
                    ),
                  ],
                ),
              ),
            ),
            // Decorative blobs for background depth - More Vibrant
            Positioned(
              top: -80,
              right: -40,
              child: _BackgroundBlob(
                color: theme.colorScheme.primary.withValues(
                  alpha: isDark ? 0.4 : 0.3,
                ),
                size: 350,
              ),
            ),
            Positioned(
              bottom: 40,
              left: -80,
              child: _BackgroundBlob(
                color: theme.colorScheme.secondary.withValues(
                  alpha: isDark ? 0.3 : 0.25,
                ),
                size: 450,
              ),
            ),
            if (body != null) SafeArea(child: body!),
          ],
        ),
        floatingActionButton: floatingActionButton,
        bottomNavigationBar: bottomNavigationBar,
      );
    }

    return Scaffold(
      appBar: appBar,
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}

class _BackgroundBlob extends StatelessWidget {
  final Color color;
  final double size;

  const _BackgroundBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
        child: Container(color: Colors.transparent),
      ),
    );
  }
}

class AestheticContainer extends ConsumerWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BorderRadius? borderRadius;
  final bool isPressed;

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
    this.isPressed = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(appPreferencesProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bRadius = borderRadius ?? BorderRadius.circular(kNeuBorderRadius);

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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: bRadius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: kGlassBlur, sigmaY: kGlassBlur),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: isDark ? 0.12 : 0.25),
                    Colors.white.withValues(alpha: isDark ? 0.04 : 0.08),
                  ],
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTap,
                  onLongPress: onLongPress,
                  splashColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                  highlightColor: Colors.transparent,
                  borderRadius: bRadius,
                  child: Padding(
                    padding: padding ?? EdgeInsets.zero,
                    child: child,
                  ),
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

      return AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: bRadius,
          boxShadow: isPressed
              ? [] // Pressed state usually has inset shadows, but standard Neu uses no shadow or subtle border
              : [
                  BoxShadow(
                    color: shadowLight,
                    offset: const Offset(-6, -6),
                    blurRadius: kNeuBlurRadius,
                    spreadRadius: kNeuSpreadRadius,
                  ),
                  BoxShadow(
                    color: shadowDark,
                    offset: const Offset(6, 6),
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
            splashColor: shadowDark.withValues(alpha: 0.2),
            highlightColor: Colors.transparent,
            child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
          ),
        ),
      );
    }
  }
}

class AestheticDialog extends ConsumerWidget {
  final Widget? title;
  final Widget child;
  final List<Widget>? actions;

  const AestheticDialog({
    super.key,
    this.title,
    required this.child,
    this.actions,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Center(
      child: AestheticContainer(
        margin: const EdgeInsets.all(kSpaceLG),
        padding: const EdgeInsets.all(kSpaceLG),
        borderRadius: BorderRadius.circular(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null) ...[
              DefaultTextStyle(
                style: theme.textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
                child: title!,
              ),
              const SizedBox(height: kSpaceMD),
            ],
            DefaultTextStyle(
              style: theme.textTheme.bodyMedium!.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              child: child,
            ),
            if (actions != null) ...[
              const SizedBox(height: kSpaceLG),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: actions!.map((a) {
                  return Padding(
                    padding: const EdgeInsets.only(left: kSpaceSM),
                    child: a,
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Future<T?> showAestheticDialog<T>({
  required BuildContext context,
  required Widget child,
  Widget? title,
  List<Widget>? actions,
}) {
  return showDialog<T>(
    context: context,
    builder: (context) =>
        AestheticDialog(title: title, actions: actions, child: child),
  );
}
