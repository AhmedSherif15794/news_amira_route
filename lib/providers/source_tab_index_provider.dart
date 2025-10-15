import 'package:flutter/material.dart';

class SourceTabIndexProvider extends ChangeNotifier {
  int currentTabIndex = 0;

  void changeTabIndex(int newIndex) {
    if (newIndex == currentTabIndex) {
      return;
    }
    currentTabIndex = newIndex;
    notifyListeners();
  }
}
