import 'package:flutter/material.dart';

class StatisticViewModel extends ChangeNotifier {
  int _selectedCardItemIndex = 0;
  int get selectedCardItemIndex => _selectedCardItemIndex;
  
  set selectedCardItemIndex(int index) {
    _selectedCardItemIndex = index;
    notifyListeners();
  }
}
