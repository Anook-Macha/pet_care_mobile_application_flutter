import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/providers/home_screen_provider.dart';
import 'package:pet_care_mobile_app/providers/home_tab_provider.dart';
import 'package:provider/provider.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeScreenProvider>(
      builder: (context, value, child) => BottomNavigationBar(
        currentIndex: value.currentIndex,
        onTap: (index) => value.changeTab(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        
      ),
    );
  }
}
