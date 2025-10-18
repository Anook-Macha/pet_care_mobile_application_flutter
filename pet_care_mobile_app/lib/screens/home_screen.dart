import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/providers/home_screen_provider.dart';
import 'package:provider/provider.dart';

import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeScreenProvider>(
      builder: (context, value, child) => Scaffold(
        body: value.tabs[value.currentIndex],
        bottomNavigationBar: const BottomNavBar(),
      ),
    );
  }
}
