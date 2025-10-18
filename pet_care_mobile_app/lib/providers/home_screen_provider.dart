import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/screens/home_tab/home_tab_view.dart';
import 'package:pet_care_mobile_app/screens/my_bookings_tab.dart';
import 'package:pet_care_mobile_app/screens/profile_tab.dart';

class HomeScreenProvider extends ChangeNotifier {
  int currentIndex = 0;

  final List<Widget> _tabs = [HomeTabView(), MyBookingsTab(), ProfileTab()];
  List<Widget> get tabs => _tabs;
  void changeTab(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
