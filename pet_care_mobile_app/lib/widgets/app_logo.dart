import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/core/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.pets, size: 100, color: AppColors.primaryColor);
  }
}
