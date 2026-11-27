import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (MaterialApp, ThemeData, Scaffold, ListView, ListTile, etc.)
import '01_ephemeral_state/ephemeral_counter_screen.dart';
// Imports Lesson 01 screen demonstrating local `setState()` state management
import '02_lifting_state_up/lifting_state_screen.dart';
// Imports Lesson 02 screen demonstrating lifting shared state up to a parent widget
import '03_value_notifier/value_notifier_screen.dart';
// Imports Lesson 03 screen demonstrating `ValueNotifier` and `ValueListenableBuilder`
import '04_change_notifier/change_notifier_screen.dart';
// Imports Lesson 04 screen demonstrating `ChangeNotifier` controller separation and `ListenableBuilder`
import '05_inherited_widget/inherited_screen.dart';
// Imports Lesson 05 screen demonstrating `InheritedWidget` data sharing down the widget tree

void main() {
  runApp(const StateManagementLectureApp());
  // Entry point: starts the Flutter app with `StateManagementLectureApp` as the root widget
}

class StateManagementLectureApp extends StatelessWidget {
  // Root StatelessWidget configuring app-wide Material theme, title, and starting screen
  const StateManagementLectureApp({super.key});
  // Const constructor accepting an optional widget key (`super.key`)

  @override
  Widget build(BuildContext context) {
    // Builds the root `MaterialApp` widget
    return MaterialApp(
      // Configures Material Design app behavior, theme, and initial route (`home`)
      title: 'Flutter Basic State Management',
      // App title used by the OS (such as Android task switcher)
      debugShowCheckedModeBanner: false,
      // Hides the top-right "DEBUG" ribbon in debug builds
      theme: ThemeData(
        // Defines the app's visual theme configuration
        useMaterial3: true,
        // Enables Material Design 3 components and color tokens
        colorSchemeSeed: Colors.indigo,
        // Generates a cohesive color palette seeded from `Colors.indigo`
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2),
        // Centers all `AppBar` titles by default and sets app bar elevation to 2
      ),
      home: const LectureCatalogScreen(),
      // Sets `LectureCatalogScreen` as the first screen displayed when the app opens
    );
  }
}

class LectureCatalogScreen extends StatelessWidget {
  // StatelessWidget displaying the list of five state-management lesson screens
  const LectureCatalogScreen({super.key});
  // Const constructor accepting an optional widget key (`super.key`)

  @override
  Widget build(BuildContext context) {
    // Builds the catalog screen with a scrollable list of lesson modules
    final lectureModules = [
      // Ordered list of `_ModuleItem` entries representing lessons 01 through 05
      _ModuleItem(
        // Lesson 01 entry: local ephemeral state with `setState`
        title: '01. Ephemeral State (setState)',
        // Module title shown in the list item
        subtitle: 'StatefulWidget-এর অভ্যন্তরীণ লোকাল স্টেট ম্যানেজমেন্ট',
        // Bangla subtitle describing local state inside a `StatefulWidget`
        icon: Icons.looks_one_rounded,
        // Rounded "1" badge icon
        screen: const EphemeralCounterScreen(),
        // Target screen opened when tapping Lesson 01
      ),
      _ModuleItem(
        // Lesson 02 entry: lifting state up to a common parent
        title: '02. Lifting State Up',
        // Module title shown in the list item
        subtitle: 'কমন প্যারেন্ট উইজেটে স্টেট রাখা এবং কলব্যাক পাঠানো',
        // Bangla subtitle describing parent state and upward callbacks
        icon: Icons.looks_two_rounded,
        // Rounded "2" badge icon
        screen: const LiftingStateScreen(),
        // Target screen opened when tapping Lesson 02
      ),
      _ModuleItem(
        // Lesson 03 entry: fine-grained reactive updates with `ValueNotifier`
        title: '03. ValueNotifier & Builder',
        // Module title shown in the list item
        subtitle: 'অপ্রয়োজনীয় rebuild ছাড়া সূক্ষ্ম ও দ্রুত রিঅ্যাক্টিভ আপডেট',
        // Bangla subtitle describing targeted rebuilds without full-screen rebuilds
        icon: Icons.looks_3_rounded,
        // Rounded "3" badge icon
        screen: const ValueNotifierScreen(),
        // Target screen opened when tapping Lesson 03
      ),
      _ModuleItem(
        // Lesson 04 entry: separating state logic via `ChangeNotifier`
        title: '04. ChangeNotifier Architecture',
        // Module title shown in the list item
        subtitle: 'UI থেকে বিজনেস লজিককে আলাদা রাখার সবচেয়ে জনপ্রিয় পদ্ধতি',
        // Bangla subtitle describing separating business logic from the UI
        icon: Icons.looks_4_rounded,
        // Rounded "4" badge icon
        screen: const ChangeNotifierScreen(),
        // Target screen opened when tapping Lesson 04
      ),
      _ModuleItem(
        // Lesson 05 entry: tree propagation via `InheritedWidget`
        title: '05. InheritedWidget Core',
        // Module title shown in the list item
        subtitle: 'Provider এবং Theme.of(context) এর ভেতরের মূল মেকানিজম',
        // Bangla subtitle explaining the mechanism behind `Provider` and `Theme.of(context)`
        icon: Icons.looks_5_rounded,
        // Rounded "5" badge icon
        screen: const InheritedScreen(),
        // Target screen opened when tapping Lesson 05
      ),
    ];

    return Scaffold(
      // Provides basic Material screen structure (app bar + scrollable list body)
      appBar: AppBar(title: const Text('Flutter State Management লেকচার')),
      // Top app bar showing the catalog screen title
      body: ListView.separated(
        // Builds a scrollable vertical list with dividers between items on demand
        padding: const EdgeInsets.all(16),
        // Adds 16px padding around the entire list
        itemCount: lectureModules.length,
        // Total number of lesson rows to render (5)
        separatorBuilder: (context, index) => const Divider(height: 1),
        // Inserts a thin 1px horizontal divider between each `ListTile`
        itemBuilder: (context, index) {
          // Builds each row lazily as the user scrolls
          final item = lectureModules[index];
          // Gets the `_ModuleItem` for the current row `index`
          return ListTile(
            // Standard Material list row with leading icon, title, subtitle, and trailing arrow
            contentPadding: const EdgeInsets.symmetric(
              // Vertical and horizontal inner padding for each row
              vertical: 8,
              // 8px top and bottom padding
              horizontal: 8,
              // 8px left and right padding
            ),
            leading: CircleAvatar(
              // Circular badge placed at the start of the `ListTile`
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              // Soft primary-container background color from the current theme
              child: Icon(
                // Icon inside the circular badge
                item.icon,
                // Uses the module's numbered icon (`1` through `5`)
                color: Theme.of(context).colorScheme.primary,
                // Colors the icon with the theme's primary color
              ),
            ),
            title: Text(
              // Primary row label showing the numbered module name
              item.title,
              // Displays `item.title`
              style: const TextStyle(fontWeight: FontWeight.bold),
              // Makes the module title bold
            ),
            subtitle: Text(item.subtitle),
            // Secondary line below the title explaining what the lesson covers
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            // Small right-chevron icon indicating the row opens another screen
            onTap: () {
              // Runs when the user taps this lesson row
              Navigator.push(
                // Pushes the selected lesson screen onto the navigation stack
                context,
                // BuildContext used to locate the `Navigator`
                MaterialPageRoute(builder: (context) => item.screen),
                // Creates a platform-appropriate route transition returning `item.screen`
              );
            },
          );
        },
      ),
    );
  }
}

class _ModuleItem {
  // Simple model class grouping metadata and target screen widget for one lesson row
  final String title;
  // Lesson heading text
  final String subtitle;
  // Short lesson description
  final IconData icon;
  // Icon shown in the leading badge
  final Widget screen;
  // Destination screen widget pushed on tap

  _ModuleItem({
    // Constructor initializing all four required fields of `_ModuleItem`
    required this.title,
    // Requires a lesson `title`
    required this.subtitle,
    // Requires a lesson `subtitle`
    required this.icon,
    // Requires a badge `icon`
    required this.screen,
    // Requires a destination `screen` widget
  });
}