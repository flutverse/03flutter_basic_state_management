import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (Card, Container, Column, Text, Semantics, etc.)

class CounterDisplay extends StatelessWidget {
  // StatelessWidget because it only displays `currentScore` received from its parent and owns no mutable state
  final int currentScore;
  // Immutable score value passed in by the parent widget

  const CounterDisplay({super.key, required this.currentScore});
  // Constructor requiring `currentScore` and forwarding optional `super.key`

  @override
  Widget build(BuildContext context) {
    // Rebuilds when the parent passes a new `currentScore`
    return Card(
      // Material card surface container
      elevation: 3,
      // Shadow depth of 3 logical pixels
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      // Rounds all four corners of the card with a 12px radius
      child: Container(
        // Wraps content for full-width sizing and inner padding
        width: double.infinity,
        // Expands horizontally to fill the parent's width
        padding: const EdgeInsets.all(24),
        // Adds 24px of inner spacing on all sides
        child: Column(
          // Arranges child widgets vertically from top to bottom
          children: [
            // Widgets stacked inside the card
            const Text(
              // Static title identifying this display child widget
              'চাইল্ড ১ (ডিসপ্লে উইজেট)',
              // Label text displayed at the top of the card
              style: TextStyle(
                // Configures title font weight and color
                fontWeight: FontWeight.w600,
                // Semi-bold font weight
                color: Colors.black54,
                // Dark grey text color
              ),
            ),
            const SizedBox(height: 10),
            // Adds 10px of vertical space below the title
            Semantics(
              // Adds screen-reader accessibility info for the score
              liveRegion: true,
              // Announces updates automatically when `currentScore` changes
              label: 'স্কোর: $currentScore পয়েন্ট',
              // Spoken text read aloud by accessibility services
              child: Text(
                // Displays the numeric score on screen
                '$currentScore',
                // Converts `currentScore` into text (e.g., `0`, `10`)
                style: const TextStyle(
                  // Styles the large score number
                  fontSize: 48,
                  // Large 48px font size
                  fontWeight: FontWeight.bold,
                  // Bold text weight
                  color: Colors.deepPurple,
                  // Deep purple text color
                ),
              ),
            ),
            const Text('পয়েন্ট সংগৃহীত'),
            // Static caption below the score number
          ],
        ),
      ),
    );
  }
}