import 'package:flutter/material.dart';
// Imports Flutter Material Design widgets (Scaffold, AppBar, Column, Spacer, Container, etc.)
import 'widgets/counter_display.dart';
// Imports the child widget that displays the shared score (`CounterDisplay`)
import 'widgets/counter_controller_buttons.dart';
// Imports the child widget with buttons that trigger score changes (`CounterControllerButtons`)

class LiftingStateScreen extends StatefulWidget {
  // StatefulWidget acting as the common parent holding `_sharedScore` for both child widgets
  const LiftingStateScreen({super.key});
  // Constructor accepting an optional widget key (`super.key`)

  @override
  State<LiftingStateScreen> createState() => _LiftingStateScreenState();
  // Creates the State object (`_LiftingStateScreenState`) that stores `_sharedScore`
}

class _LiftingStateScreenState extends State<LiftingStateScreen> {
  // Private State class holding shared mutable state and update methods
  int _sharedScore = 0;
  // Shared score state lifted to the parent so both children stay in sync (starts at 0)

  void _increaseScore() {
    // Callback passed to `CounterControllerButtons` to increase `_sharedScore` by 10
    setState(() {
      // Marks the parent State dirty and triggers `build()` to pass the new score down
      _sharedScore += 10;
      // Adds 10 to `_sharedScore`
    });
  }

  void _resetScore() {
    // Callback passed to `CounterControllerButtons` to reset `_sharedScore` back to 0
    setState(() {
      // Triggers a rebuild after resetting `_sharedScore`
      _sharedScore = 0;
      // Sets `_sharedScore` back to 0
    });
  }

  void _decreaseScore() {
    // Callback passed to `CounterControllerButtons` to decrease `_sharedScore` by 10
    setState(() {
      // Triggers a rebuild after decreasing `_sharedScore`
      _sharedScore -= 10;
      // Subtracts 10 from `_sharedScore`
    });
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilds the parent and passes updated `_sharedScore` down whenever `setState()` runs
    return Scaffold(
      // Provides basic Material screen layout (app bar + body)
      appBar: AppBar(title: const Text('02. Lifting State Up')),
      // Top app bar showing the lesson title
      body: Padding(
        // Adds outer padding around the screen content
        padding: const EdgeInsets.all(16.0),
        // 16px padding on all four sides
        child: Column(
          // Arranges the helper note, display child, controller child, and footer note vertically
          children: [
            // Widgets stacked top to bottom inside the screen body
            const Text(
              // Static instruction explaining how parent state flows to children
              'প্যারেন্ট উইজেট স্টেট ধরে রাখে এবং চাইল্ডদের কাছে পাস করে',
              // Bangla note displayed at the top of the body
              style: TextStyle(fontSize: 14, color: Colors.grey),
              // Small grey caption style
              textAlign: TextAlign.center,
              // Centers the text horizontally
            ),
            const SizedBox(height: 20),
            // Adds 20px vertical spacing below the top instruction
            CounterDisplay(currentScore: _sharedScore),
            // Child 1 ("Data Down"): receives `_sharedScore` and renders the updated score card
            const SizedBox(height: 24),
            // Adds 24px vertical spacing between the display card and controller buttons
            CounterControllerButtons(
              // Child 2 ("Callback Up"): receives parent functions to run when buttons are tapped
              onIncrement: _increaseScore,
              // Connects the "+10" button to `_increaseScore`
              onDecrement: _decreaseScore,
              // Connects the "-10" button to `_decreaseScore`
              onReset: _resetScore,
              // Connects the "0" button to `_resetScore`
            ),
            const Spacer(),
            // Pushes the bottom lecture note container down to the bottom of the available space
            Container(
              // Styled box holding the takeaway note on lifting state up
              padding: const EdgeInsets.all(12),
              // 12px inner padding around the note text
              decoration: BoxDecoration(
                // Visual styling for the note box
                color: Colors.blue.shade50,
                // Soft light-blue background fill
                borderRadius: BorderRadius.circular(8),
                // Rounds the box corners by 8px
                border: Border.all(color: Colors.blue.shade200),
                // Thin light-blue border around the box
              ),
              child: const Text(
                // Static summary of the lifting-state-up rule and prop-drilling limitation
                '📌 নিয়ম: "Data Flows Down, Events/Callbacks Bubble Up"\n'
                // Core rule: state passes down as props; events travel up via callbacks
                'সীমাবদ্ধতা: উইজেট ট্রি অনেক গভীর হলে এই পদ্ধতিতে "Prop Drilling" সমস্যা তৈরি হয়।',
                // Limitation: deep widget trees cause repetitive prop passing ("Prop Drilling")
                style: TextStyle(color: Colors.indigo, fontSize: 13),
                // Indigo text at size 13
              ),
            ),
          ],
        ),
      ),
    );
  }
}