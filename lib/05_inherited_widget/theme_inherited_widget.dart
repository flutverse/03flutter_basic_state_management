import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (here mainly providing `Color` and `InheritedWidget`)

class AppThemeConfig {
  // Plain immutable data class holding the theme properties shared down the widget tree
  final Color primaryColor;
  // Main accent/primary color for the current theme
  final String appTitle;
  // Application title string shared with descendants
  final bool isDarkMode;
  // Boolean flag indicating whether dark mode is active

  const AppThemeConfig({
    // Const constructor so instances with constant values can be created efficiently
    required this.primaryColor,
    // Requires a `Color` for `primaryColor`
    required this.appTitle,
    // Requires a `String` for `appTitle`
    required this.isDarkMode,
    // Requires a `bool` for `isDarkMode`
  });
}

class ThemeInheritedWidget extends InheritedWidget {
  // Custom `InheritedWidget` that shares `config` and `onToggleTheme` with descendant widgets via `context`
  final AppThemeConfig config;
  // Current theme configuration object passed down the tree
  final VoidCallback onToggleTheme;
  // Callback function passed down so descendants can request a theme toggle

  const ThemeInheritedWidget({
    // Constructor for `ThemeInheritedWidget`
    super.key,
    // Passes optional widget key to `InheritedWidget`
    required this.config,
    // Requires an `AppThemeConfig` instance
    required this.onToggleTheme,
    // Requires a callback to toggle the theme
    required super.child,
    // Requires the descendant widget subtree (`child`) that can read this inherited data
  });

  static ThemeInheritedWidget of(BuildContext context) {
    // Convention helper method allowing descendants to write `ThemeInheritedWidget.of(context)`
    final ThemeInheritedWidget? result = context
        // Looks up the nearest `ThemeInheritedWidget` above `context` in the widget tree
        .dependOnInheritedWidgetOfExactType<ThemeInheritedWidget>();
        // Registers `context`'s widget as a dependent so it rebuilds when `updateShouldNotify` returns `true`
    assert(result != null, 'No ThemeInheritedWidget found in context');
    // Fails fast during development with a clear error message if no `ThemeInheritedWidget` exists above `context`
    return result!;
    // Returns the non-null `ThemeInheritedWidget` instance
  }

  @override
  bool updateShouldNotify(ThemeInheritedWidget oldWidget) {
    // Tells Flutter whether dependent widgets should rebuild when a new `ThemeInheritedWidget` replaces `oldWidget`
    return config.isDarkMode != oldWidget.config.isDarkMode ||
        // Returns `true` if dark mode changed
        config.primaryColor != oldWidget.config.primaryColor;
        // Or returns `true` if `primaryColor` changed (avoids rebuilding if only unrelated wrapper changes occur)
  }
}