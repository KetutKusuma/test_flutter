import 'package:flutter/material.dart';

class IncrementCounterProvider with ChangeNotifier {
  int _counter = 10;

  int get counter => _counter;

  void increment() {
    _counter++;
    notifyListeners();
  }
}
