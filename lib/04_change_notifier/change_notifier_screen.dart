import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (Scaffold, AppBar, ListenableBuilder, buttons, etc.)
import 'counter_controller.dart';
// Imports `CounterController` (a `ChangeNotifier` holding `count`, `isLoading`, and actions)

class ChangeNotifierScreen extends StatefulWidget {
  // StatefulWidget here manages the lifecycle (`initState` and `dispose`) of `_controller`
  const ChangeNotifierScreen({super.key});
  // Constructor accepting an optional widget key (`super.key`)

  @override
  State<ChangeNotifierScreen> createState() => _ChangeNotifierScreenState();
  // Creates `_ChangeNotifierScreenState` to hold and clean up `_controller`
}

class _ChangeNotifierScreenState extends State<ChangeNotifierScreen> {
  // Private State class holding the controller instance and screen build logic
  late final CounterController _controller;
  // Controller reference initialized in `initState()` and never reassigned afterward

  @override
  void initState() {
    // Runs once when this State object is inserted into the widget tree
    super.initState();
    // Calls the parent `State.initState()` setup
    _controller = CounterController();
    // Creates the `CounterController` instance that manages count and loading state
  }

  @override
  void dispose() {
    // Runs when this screen is permanently removed from the widget tree
    _controller.dispose();
    // Disposes `_controller` to remove listeners and prevent memory leaks
    super.dispose();
    // Calls the parent `State.dispose()` cleanup
  }

  @override
  Widget build(BuildContext context) {
    // Builds the screen structure; stays stable while `ListenableBuilder` handles state updates
    return Scaffold(
      // Provides basic Material screen layout (app bar + body)
      appBar: AppBar(title: const Text('04. ChangeNotifier Architecture')),
      // Top app bar showing the lesson title
      body: Center(
        // Centers the inner padded column inside the screen body
        child: Padding(
          // Adds outer spacing around the column
          padding: const EdgeInsets.all(16.0),
          // 16px padding on all four sides
          child: Column(
            // Arranges the architecture label, reactive display, and action buttons vertically
            mainAxisAlignment: MainAxisAlignment.center,
            // Vertically centers children inside the `Column`
            children: [
              // Widgets stacked top to bottom inside the `Column`
              const Text(
                // Static label summarizing the `ChangeNotifier` + `ListenableBuilder` pattern
                'ChangeNotifier (State) + ListenableBuilder (UI)',
                // Heading text shown above the reactive area
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                // Bold text at size 16
              ),
              const SizedBox(height: 24),
              // Adds 24px vertical spacing above `ListenableBuilder`
              ListenableBuilder(
                // Listens to `_controller` and rebuilds only this subtree when `notifyListeners()` runs
                listenable: _controller,
                // Connects this builder to the `_controller` `ChangeNotifier`
                builder: (context, child) {
                  // Rebuilds this inner UI whenever `_controller` notifies its listeners
                  if (_controller.isLoading) {
                    // Checks if an async network fetch is currently in progress
                    return const Column(
                      // Shows a spinner and loading message while waiting for async data
                      children: [
                        // Loading indicator and status text
                        CircularProgressIndicator(),
                        // Spinning progress indicator
                        SizedBox(height: 12),
                        // 12px vertical gap between spinner and message
                        Text('নেটওয়ার্ক থেকে ডেটা লোড হচ্ছে...'),
                        // Bangla loading message
                      ],
                    );
                  }

                  return Semantics(
                    // Adds screen-reader accessibility info for the counter value
                    liveRegion: true,
                    // Announces count updates automatically to screen readers
                    label: 'কন্ট্রোলারের মান: ${_controller.count}',
                    // Spoken label reading the current `_controller.count`
                    child: Text(
                      // Displays the current counter number from `_controller`
                      '${_controller.count}',
                      // Converts `_controller.count` to text
                      style: const TextStyle(
                        // Styles the large counter display
                        fontSize: 54,
                        // Large 54px font size
                        fontWeight: FontWeight.w900,
                        // Extra-bold font weight
                        color: Colors.orange,
                        // Orange text color
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              // Adds 32px vertical spacing between the counter/loader and control buttons
              Row(
                // Places the decrement and increment buttons side by side horizontally
                mainAxisAlignment: MainAxisAlignment.center,
                // Centers the buttons horizontally in the row
                children: [
                  // Decrement and increment buttons
                  ElevatedButton(
                    // Material elevated button to decrease the counter
                    onPressed: _controller.decrement,
                    // Calls `_controller.decrement` when tapped
                    style: ElevatedButton.styleFrom(
                      // Sets minimum button dimensions
                      minimumSize: const Size(100, 48),
                      // 100px width by 48px height
                    ),
                    child: const Text('- কমান'),
                    // Button label to decrease value
                  ),
                  const SizedBox(width: 16),
                  // Adds 16px horizontal space between the two buttons
                  ElevatedButton(
                    // Material elevated button to increase the counter
                    onPressed: _controller.increment,
                    // Calls `_controller.increment` when tapped
                    style: ElevatedButton.styleFrom(
                      // Sets minimum button dimensions
                      minimumSize: const Size(100, 48),
                      // 100px width by 48px height
                    ),
                    child: const Text('+ বাড়ান'),
                    // Button label to increase value
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Adds 16px vertical spacing above the async fetch button
              FilledButton.icon(
                // High-emphasis Material button with icon and label for async fetch
                onPressed: _controller.isLoading
                    // Disables the button (`null`) while `isLoading` is true to prevent duplicate requests
                    ? null
                    // Allows tapping when not currently loading
                    : _controller.simulateNetworkFetch,
                // Triggers the simulated network fetch (+50) on tap
                icon: const Icon(Icons.cloud_download),
                // Cloud download icon on the button
                label: const Text('অনলাইন ডেটা আনুন (+৫০)'),
                // Bangla button label indicating +50 fetch
                style: FilledButton.styleFrom(minimumSize: const Size(220, 48)),
                // Sets minimum button size to 220x48 pixels
              ),
            ],
          ),
        ),
      ),
    );
  }
}