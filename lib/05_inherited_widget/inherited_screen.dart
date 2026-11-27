import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (Scaffold, AppBar, Column, Icon, ElevatedButton, etc.)
import 'theme_inherited_widget.dart';
// Imports `ThemeInheritedWidget`, `AppThemeConfig`, and the `.of(context)` lookup helper

class InheritedScreen extends StatefulWidget {
  // StatefulWidget here owns `_isDark` and passes theme data + toggle callback down via `ThemeInheritedWidget`
  const InheritedScreen({super.key});
  // Constructor accepting an optional widget key (`super.key`)

  @override
  State<InheritedScreen> createState() => _InheritedScreenState();
  // Creates `_InheritedScreenState` to hold `_isDark` and `_toggleTheme`
}

class _InheritedScreenState extends State<InheritedScreen> {
  // Private State class holding mutable theme boolean `_isDark`
  bool _isDark = false;
  // Tracks whether dark mode is active (starts as `false` for light mode)

  void _toggleTheme() {
    // Toggles `_isDark` and triggers a rebuild so a new `ThemeInheritedWidget` is supplied
    setState(() {
      // Marks this State dirty and schedules `build()` to run
      _isDark = !_isDark;
      // Flips `_isDark` between `true` and `false`
    });
  }

  @override
  Widget build(BuildContext context) {
    // Builds the updated `AppThemeConfig` and wraps `_DeepChildScaffold` in `ThemeInheritedWidget`
    final themeConfig = AppThemeConfig(
      // Creates a theme configuration object matching the current `_isDark` state
      primaryColor: _isDark ? Colors.purpleAccent : Colors.indigo,
      // Uses purpleAccent in dark mode and indigo in light mode
      appTitle: 'ইনহেরিটেড স্টেট আর্কিটেকচার',
      // Bangla title shared through the inherited config
      isDarkMode: _isDark,
      // Passes the current dark-mode flag into `themeConfig`
    );

    return ThemeInheritedWidget(
      // Provides `themeConfig` and `_toggleTheme` down the widget tree without manual constructor chaining
      config: themeConfig,
      // Supplies the current `AppThemeConfig` to descendants
      onToggleTheme: _toggleTheme,
      // Supplies the callback that descendants can invoke to toggle the theme
      child: const _DeepChildScaffold(),
      // Child subtree (`const` because `_DeepChildScaffold` itself takes no constructor arguments)
    );
  }
}

class _DeepChildScaffold extends StatelessWidget {
  // StatelessWidget reading theme data directly from an ancestor `ThemeInheritedWidget` via `context`
  const _DeepChildScaffold();
  // Const constructor with no required parameters

  @override
  Widget build(BuildContext context) {
    // Looks up `ThemeInheritedWidget` and subscribes this widget to rebuild when it changes
    final inherited = ThemeInheritedWidget.of(context);
    // Fetches the nearest `ThemeInheritedWidget` above `context` and registers a dependency on it

    return Scaffold(
      // Builds the Material screen whose colors react to `inherited.config`
      backgroundColor: inherited.config.isDarkMode
          // Sets scaffold background based on `isDarkMode`
          ? Colors.grey.shade900
          // Dark grey background when dark mode is enabled
          : Colors.white,
      // White background when light mode is enabled
      appBar: AppBar(
        // Top app bar styled with the inherited title and primary color
        title: Text(inherited.config.appTitle),
        // Displays the app title from `inherited.config`
        backgroundColor: inherited.config.primaryColor,
        // Colors the AppBar using `inherited.config.primaryColor`
        foregroundColor: Colors.white,
        // Sets AppBar text and icon color to white
      ),
      body: Center(
        // Centers the column inside the screen body
        child: Column(
          // Stacks the theme icon, mode label, and toggle button vertically
          mainAxisAlignment: MainAxisAlignment.center,
          // Vertically centers children inside the `Column`
          children: [
            // Child widgets inside the column
            Icon(
              // Shows a moon or sun icon depending on the active theme
              inherited.config.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              // `dark_mode` icon when `_isDark` is true, `light_mode` icon when false
              size: 72,
              // Large 72px icon size
              color: inherited.config.primaryColor,
              // Colors the icon with `inherited.config.primaryColor`
            ),
            const SizedBox(height: 16),
            // Adds 16px vertical space between the icon and status text
            Text(
              // Displays current mode status in Bangla
              inherited.config.isDarkMode
                  // Checks whether dark mode is active
                  ? 'ডার্ক মোড সক্রিয়'
                  // Shown when dark mode is on
                  : 'লাইট মোড সক্রিয়',
              // Shown when light mode is on
              style: TextStyle(
                // Adjusts text color for contrast against the background
                fontSize: 20,
                // 20px font size
                color: inherited.config.isDarkMode
                    // Checks dark mode for text color
                    ? Colors.white
                    // White text on dark background
                    : Colors.black87,
                // Dark text on white background
              ),
            ),
            const SizedBox(height: 24),
            // Adds 24px vertical space above the theme toggle button
            ElevatedButton.icon(
              // Button that triggers `_toggleTheme` upward through `inherited.onToggleTheme`
              onPressed: inherited.onToggleTheme,
              // Calls the parent's `_toggleTheme` callback when pressed
              icon: const Icon(Icons.color_lens),
              // Color-lens icon on the button
              label: const Text('থিম পরিবর্তন করুন'),
              // Bangla button label ("Change Theme")
              style: ElevatedButton.styleFrom(
                // Configures button dimensions and theme colors
                minimumSize: const Size(160, 48),
                // Sets minimum button width to 160px and height to 48px
                backgroundColor: inherited.config.primaryColor,
                // Matches button fill color to `inherited.config.primaryColor`
                foregroundColor: Colors.white,
                // White icon and label color
              ),
            ),
          ],
        ),
      ),
    );
  }
}