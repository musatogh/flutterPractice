// FILE 1: counter_controller.dart
import 'package:flutter/foundation.dart';

class CounterController extends ChangeNotifier {
  // Private state variables
  int _count = 0;
  bool _isLoading = false;

  // Public read-only getters for the UI to display
  int get count => _count;
  bool get isLoading => _isLoading;

  // Public action method called when user taps a button
  Future<void> incrementAsync() async {
    if (_isLoading) return; // Prevents double-taps while loading!

    _isLoading = true;
    notifyListeners(); // Tells Flutter UI: "Rebuild now, show spinner!"

    await Future.delayed(const Duration(seconds: 1)); // Fake API call

    _count++;
    _isLoading = false;
    notifyListeners(); // Tells Flutter UI: "Rebuild now, show new count!"
  }
}
