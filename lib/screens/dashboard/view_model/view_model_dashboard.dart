import 'package:flutter/material.dart';

class DashBoardViewModel extends ChangeNotifier{
  final TextEditingController searchController =TextEditingController();

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}