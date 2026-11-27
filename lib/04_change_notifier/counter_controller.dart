import 'package:flutter/foundation.dart';
// Imports Dart/Flutter foundation utilities (provides `ChangeNotifier` without importing UI widgets)

class CounterController extends ChangeNotifier {
  // Pure Dart state/logic class extending `ChangeNotifier` so listeners can react to state changes
  int _count = 0;
  // Private counter state (starts at 0; kept private to prevent direct outside mutation)
  bool _isLoading = false;
  // Private loading flag indicating whether an async operation is running (starts as `false`)

  int get count => _count;
  // Read-only getter exposing `_count` to the UI (`count` cannot be overwritten externally)
  bool get isLoading => _isLoading;
  // Read-only getter exposing `_isLoading` to the UI

  void increment() {
    // Business logic method to increase `_count` by 1
    _count++;
    // Increments internal `_count`
    notifyListeners();
    // Alerts listening UI builders (such as `ListenableBuilder`) to rebuild with the new `count`
  }

  void decrement() {
    // Business logic method to decrease `_count` by 1
    if (_count > 0) {
      // Only decrements when `_count` is greater than 0
      _count--;
      // Subtracts 1 from `_count`
      notifyListeners();
      // Notifies listeners so the UI reflects the decreased `count`
    }
  }

  Future<void> simulateNetworkFetch() async {
    // Asynchronous business logic simulating a network request that adds 50 to `_count`
    _isLoading = true;
    // Marks loading state as active
    notifyListeners();
    // Notifies UI immediately so it can show a loading spinner

    await Future.delayed(const Duration(seconds: 2));
    // Pauses this async method for 2 seconds to simulate network latency without blocking the UI thread

    _count += 50;
    // Adds 50 to `_count` once the simulated response arrives
    _isLoading = false;
    // Marks loading as finished
    notifyListeners();
    // Notifies UI to hide the loader and display the updated `count`
  }
}