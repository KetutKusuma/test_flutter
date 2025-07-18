import 'package:flutter/material.dart';

class AritmatiksumProvider with ChangeNotifier {
  int aritmatikSum(int n) {
    return (n * (n + 1)) ~/ 2;
  }
}
