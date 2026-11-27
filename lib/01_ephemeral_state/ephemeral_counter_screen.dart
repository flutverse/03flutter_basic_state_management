import 'package:flutter/material.dart';
// Imports Material Design widgets (Scaffold, AppBar, FilledButton, etc.)

// StatefulWidget: used here because `_counter` changes on screen when buttons are tapped
class EphemeralCounterScreen extends StatefulWidget {
  // Defines a reusable screen widget whose UI can rebuild when state changes
  const EphemeralCounterScreen({super.key});
  // Constructor accepting an optional widget key (`super.key`)

  @override
  State<EphemeralCounterScreen> createState() => _EphemeralCounterScreenState();
  // Creates the linked `_EphemeralCounterScreenState` object that holds mutable state
}

// State class: holds mutable data (`_counter`) and methods that call `setState()`
class _EphemeralCounterScreenState extends State<EphemeralCounterScreen> {
  // Leading underscore `_` keeps this State class private to this file
  int _counter = 0;
  // Private mutable state variable holding the current counter value (starts at 0)

  void _incrementCounter() {
    // Helper method to increase `_counter` by 1
    setState(() {
      // Marks the State dirty and schedules `build()` to re-run
      _counter++;
      // Increments `_counter` inside `setState()` so the UI shows the new number
    });
  }

  void _resetCounter() {
    // Helper method to set `_counter` back to 0
    setState(() {
      // Triggers a UI rebuild after updating `_counter`
      _counter = 0;
      // Resets `_counter` to 0
    });
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilds this screen's widget tree whenever `setState()` runs
    return Scaffold(
      // Provides basic Material screen layout (app bar + body)
      appBar: AppBar(title: const Text('01. Ephemeral State')),
      // Top bar with static title text
      body: Center(
        // Centers its child inside the available screen body
        child: Padding(
          // Adds outer spacing around the `Column`
          padding: const EdgeInsets.all(24),
          // 24 logical pixels of padding on all four sides
          child: Column(
            // Arranges child widgets vertically from top to bottom
            mainAxisAlignment: MainAxisAlignment.center,
            // Vertically centers children inside the `Column`
            children: [
              // Ordered list of widgets stacked vertically
              const Text(
                // Static label: `const` because this text never changes
                'Local state with setState()',
                // Subtitle explaining local widget state
                style: TextStyle(fontSize: 18, color: Colors.grey),
                // Sets font size 18 and grey color
              ),
              const SizedBox(height: 20),
              // Adds 20 pixels of vertical space below the subtitle
              Semantics(
                // Adds accessibility metadata for screen readers (TalkBack/VoiceOver)
                label: 'Current counter value is $_counter',
                // Spoken description updated dynamically with `_counter`
                liveRegion: true,
                // Tells screen readers to announce changes when `_counter` updates
                child: Text(
                  // Displays the live counter value
                  '$_counter',
                  // Interpolates `_counter` into a string (cannot be `const` because `_counter` changes)
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    // Reads the app's large display text style and creates a modified copy
                    fontWeight: FontWeight.bold,
                    // Makes the counter digits bold
                    color: Colors.blueAccent,
                    // Colors the counter text blue accent
                  ),
                ),
              ),
              const SizedBox(height: 28),
              // Adds 28 pixels of vertical space above the button row
              Row(
                // Arranges buttons horizontally from left to right
                mainAxisAlignment: MainAxisAlignment.center,
                // Horizontally centers the buttons in the row
                children: [
                  // Widgets placed side by side inside the `Row`
                  FilledButton.icon(
                    // High-emphasis Material button with an icon and label
                    onPressed: _incrementCounter,
                    // Calls `_incrementCounter` when tapped
                    icon: const Icon(Icons.add),
                    // Static `+` icon on the button
                    label: const Text('Increment'),
                    // Static button label
                  ),
                  const SizedBox(width: 16),
                  // Adds 16 pixels of horizontal space between the two buttons
                  OutlinedButton.icon(
                    // Outlined Material button with an icon and label
                    onPressed: _resetCounter,
                    // Calls `_resetCounter` when tapped
                    icon: const Icon(Icons.refresh),
                    // Static refresh icon on the button
                    label: const Text('Reset'),
                    // Static button label
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}