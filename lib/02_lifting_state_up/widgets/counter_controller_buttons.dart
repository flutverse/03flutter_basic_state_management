import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (Card, Row, Column, buttons, etc.)

class CounterControllerButtons extends StatelessWidget {
  // StatelessWidget because this child widget stores no score/state of its own; it just triggers parent callbacks
  final VoidCallback onIncrement;
  // Callback function passed from the parent to run when increasing the count
  final VoidCallback onDecrement;
  // Callback function passed from the parent to run when decreasing the count
  final VoidCallback onReset;
  // Callback function passed from the parent to run when resetting the count

  const CounterControllerButtons({
    // Constructor for CounterControllerButtons
    super.key,
    // Passes optional widget key to StatelessWidget
    required this.onIncrement,
    // Requires the parent to supply an onIncrement callback
    required this.onDecrement,
    // Requires the parent to supply an onDecrement callback
    required this.onReset,
    // Requires the parent to supply an onReset callback
  });

  @override
  Widget build(BuildContext context) {
    // Builds the UI card containing the three control buttons
    return Card(
      // Material container with elevation shadow
      elevation: 2,
      // Sets shadow depth to 2 logical pixels
      child: Padding(
        // Adds inner space around the Column inside the Card
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
        // 16px top/bottom padding and 12px left/right padding
        child: Column(
          // Stacks the header label, spacing, and button row vertically
          children: [
            // Child widgets inside the Column
            const Text(
              // Static heading explaining the "Callbacks Up" pattern
              'চাইল্ড ২ (কন্ট্রোলার বাটনস - Callbacks Up)',
              // Label text displayed above the buttons
              style: TextStyle(
                // Customizes font weight and text color
                fontWeight: FontWeight.w600,
                // Semi-bold font weight
                color: Colors.black54,
                // Dark grey text color
              ),
            ),
            const SizedBox(height: 16),
            // Adds 16px of vertical space between the title and the buttons
            Row(
              // Places the three buttons side by side horizontally
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              // Distributes equal space around and between the buttons
              children: [
                // Three action buttons in a horizontal row
                OutlinedButton.icon(
                  // Outlined button with an icon and label for decrementing
                  onPressed: onDecrement,
                  // Calls the parent's `onDecrement` callback when tapped
                  icon: const Icon(Icons.remove_circle, color: Colors.white),
                  // White minus-circle icon
                  label: const Text(
                    // Button text label
                    '১০ কমান',
                    // Displays '১০ কমান'
                    style: TextStyle(color: Colors.white),
                    // Makes label text white to contrast with red background
                  ),
                  style: OutlinedButton.styleFrom(
                    // Configures button size and colors
                    minimumSize: const Size(120, 48),
                    // Sets minimum width 120px and height 48px for comfortable tapping
                    backgroundColor: Colors.red,
                    // Sets red fill color behind the button
                  ),
                ),
                ElevatedButton.icon(
                  // Elevated button with an icon and label for resetting
                  onPressed: onReset,
                  // Calls the parent's `onReset` callback when tapped
                  icon: const Icon(Icons.lock_reset_outlined),
                  // Reset icon
                  label: const Text(' 0 করুণ'),
                  // Button text label to reset to 0
                  style: ElevatedButton.styleFrom(
                    // Configures button size and theme colors
                    minimumSize: const Size(120, 48),
                    // Sets minimum tap target size to 120x48 pixels
                    backgroundColor: Colors.deepPurple,
                    // Deep purple button background
                    foregroundColor: Colors.white,
                    // White icon and text color
                  ),
                ),
                OutlinedButton.icon(
                  // Outlined button with an icon and label for incrementing
                  onPressed: onIncrement,
                  // Calls the parent's `onIncrement` callback when tapped
                  icon: const Icon(Icons.add_circle, color: Colors.white),
                  // White plus-circle icon
                  label: const Text(
                    // Button text label
                    '১০ বাড়ান',
                    // Displays '১০ বাড়ান'
                    style: TextStyle(color: Colors.white),
                    // White label text over green background
                  ),
                  style: OutlinedButton.styleFrom(
                    // Configures button size and background color
                    minimumSize: const Size(120, 48),
                    // Sets minimum tap target size to 120x48 pixels
                    backgroundColor: Colors.green,
                    // Green button background
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}