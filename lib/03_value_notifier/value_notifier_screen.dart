import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (Scaffold, AppBar, ValueListenableBuilder, IconButton, etc.)

class ValueNotifierScreen extends StatefulWidget {
  // StatefulWidget here manages the lifecycle (`dispose()`) of `_itemCountNotifier`
  const ValueNotifierScreen({super.key});
  // Constructor accepting an optional widget key (`super.key`)

  @override
  State<ValueNotifierScreen> createState() => _ValueNotifierScreenState();
  // Creates `_ValueNotifierScreenState` to hold and clean up the `ValueNotifier`
}

class _ValueNotifierScreenState extends State<ValueNotifierScreen> {
  // Private State class holding the reactive notifier and update helpers
  final ValueNotifier<int> _itemCountNotifier = ValueNotifier<int>(0);
  // Holds an integer (`0` initially) and notifies only listening builders when `.value` changes

  void _addItem() {
    // Helper method to increase cart item count by 1
    _itemCountNotifier.value++;
    // Increments `.value`; triggers `ValueListenableBuilder` without calling `setState()` or top-level `build()`
  }

  void _removeItem() {
    // Helper method to decrease cart item count by 1 if above 0
    if (_itemCountNotifier.value > 0) {
      // Prevents negative item counts
      _itemCountNotifier.value--;
      // Decrements `.value` and rebuilds only the `ValueListenableBuilder` subtree
    }
  }

  @override
  void dispose() {
    // Lifecycle method called when this screen is permanently removed from the widget tree
    _itemCountNotifier.dispose();
    // Releases notifier resources and listeners to prevent memory leaks
    super.dispose();
    // Calls the parent `State.dispose()` cleanup
  }

  @override
  Widget build(BuildContext context) {
    // Runs initially and when the screen itself rebuilds—not every time `_itemCountNotifier.value` changes
    debugPrint('==> ValueNotifierScreen Top-Level Build Called!');
    // Prints to console to show that the outer screen `build()` does not repeat on count changes

    return Scaffold(
      // Provides basic Material screen structure (app bar + body)
      appBar: AppBar(title: const Text('03. ValueNotifier & Builder')),
      // Top app bar showing the lesson title
      body: Padding(
        // Adds outer padding around the centered column
        padding: const EdgeInsets.all(16.0),
        // 16px padding on all four sides
        child: Column(
          // Arranges the description, cart display builder, buttons, and tip box vertically
          mainAxisAlignment: MainAxisAlignment.center,
          // Vertically centers children inside the `Column`
          children: [
            // Widgets stacked top to bottom inside the `Column`
            const Text(
              // Static note explaining fine-grained rebuilds
              'এই পুরো স্ক্রিন Rebuild হয় না; শুধুমাত্র নিচে থাকা ValueListenableBuilder রি-বিল্ড হয়!',
              // Bangla explanation displayed above the cart indicator
              textAlign: TextAlign.center,
              // Centers the text horizontally
              style: TextStyle(fontSize: 14, color: Colors.grey),
              // Small grey caption style
            ),
            const SizedBox(height: 32),
            // Adds 32px vertical space above `ValueListenableBuilder`
            ValueListenableBuilder<int>(
              // Listens to `_itemCountNotifier` and rebuilds only this builder subtree on change
              valueListenable: _itemCountNotifier,
              // Connects this builder to `_itemCountNotifier`
              builder: (BuildContext context, int count, Widget? child) {
                // Re-runs only when `_itemCountNotifier.value` changes; receives the current `count`
                debugPrint(
                  // Prints to console only when this inner builder rebuilds
                  '==> Only ValueListenableBuilder Rebuilt! Value: $count',
                  // Logs the updated `count` value
                );
                return Column(
                  // Stacks the cart icon, spacing, and item count text vertically
                  children: [
                    // Inner widgets that update when `count` changes
                    Semantics(
                      // Adds screen-reader metadata for the cart icon
                      liveRegion: true,
                      // Announces changes automatically to screen readers
                      label: 'কার্ট আইটেম সংখ্যা: $count টি',
                      // Spoken label reflecting current `count`
                      child: Icon(
                        // Shopping cart icon whose color reacts to `count`
                        Icons.shopping_cart,
                        // Cart icon glyph
                        size: 64,
                        // 64px icon size
                        color: count > 0 ? Colors.green : Colors.grey,
                        // Green when items are in cart, grey when empty (`0`)
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Adds 12px vertical space between the icon and text
                    Text(
                      // Displays the current item count in Bangla
                      'কার্টে আইটেম আছে: $count টি',
                      // Interpolates live `count` into the text
                      style: TextStyle(
                        // Styles the count text based on whether `count` is greater than 0
                        fontSize: 22,
                        // 22px font size
                        fontWeight: FontWeight.bold,
                        // Bold text weight
                        color: count > 0 ? Colors.green : Colors.red,
                        // Green when `count` is positive, red when `0`
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 32),
            // Adds 32px vertical space between the cart display and control buttons
            Row(
              // Places the minus and plus buttons side by side horizontally
              mainAxisAlignment: MainAxisAlignment.center,
              // Centers the button row horizontally
              children: [
                // Control buttons inside the row
                IconButton.outlined(
                  // Outlined icon button for removing one item
                  onPressed: _removeItem,
                  // Calls `_removeItem` when tapped
                  icon: const Icon(Icons.remove, color: Colors.red),
                  // Red minus icon
                  style: IconButton.styleFrom(backgroundColor: Colors.red[100]),
                  // Light red background tint
                  tooltip: 'একটি আইটেম বাদ দিন',
                  // Accessibility and long-press tooltip text
                ),
                const SizedBox(width: 24),
                // Adds 24px horizontal space between the two buttons
                IconButton.outlined(
                  // Outlined icon button for adding one item
                  style: IconButton.styleFrom(
                    // Configures button background color
                    backgroundColor: Colors.green[100],
                    // Light green background tint
                  ),
                  onPressed: _addItem,
                  // Calls `_addItem` when tapped
                  icon: const Icon(Icons.add, color: Colors.green),
                  // Green plus icon
                  tooltip: 'একটি আইটেম যোগ করুন',
                  // Accessibility and long-press tooltip text
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Adds 40px vertical space above the benefit note box
            Container(
              // Styled container holding the performance takeaway
              padding: const EdgeInsets.all(12),
              // 12px inner padding around the note text
              decoration: BoxDecoration(
                // Visual box styling
                color: Colors.green.shade50,
                // Soft light-green fill color
                borderRadius: BorderRadius.circular(8),
                // 8px rounded corners
                border: Border.all(color: Colors.green.shade300),
                // Light-green border around the box
              ),
              child: const Text(
                // Static summary explaining why `ValueNotifier` improves performance
                '⚡ সুবিধা: ValueNotifier অত্যন্ত হালকা (Lightweight) এবং উচ্চ পারফরম্যান্স দেয়, '
                // First part of the Bangla performance note
                'কারণ এটি অ্যাপের পুরো উইজেট ট্রির বড় অংশকে অপ্রয়োজনীয় rebuild হওয়া থেকে বাঁচায়।',
                // Second part explaining avoided unnecessary rebuilds
                style: TextStyle(color: Colors.teal, fontSize: 13),
                // Teal text at size 13
              ),
            ),
          ],
        ),
      ),
    );
  }
}