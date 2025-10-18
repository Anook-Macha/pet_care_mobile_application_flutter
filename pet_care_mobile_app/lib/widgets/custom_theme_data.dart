import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class CustomThemeData {
  static getThemeData() => ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: AppColors.primaryColor),
    primarySwatch: Colors.blue,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.primaryColor70,
      selectedItemColor: Colors.white,
      selectedLabelStyle: TextStyle(color: Colors.white),
      unselectedItemColor: Colors.grey,
      unselectedLabelStyle:TextStyle(color:  Colors.grey)
    ),
    scaffoldBackgroundColor: AppColors.backgroundColor,
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
