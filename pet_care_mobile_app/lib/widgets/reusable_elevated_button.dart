import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/core/app_colors.dart';

class ReusableElevatedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final double? height;
  final double? width;

  const ReusableElevatedButton({
    super.key,
    required this.onPressed,
    required this.label,
     this.height,
     this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: ContinuousRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.white,
        ),
        child: Text(label),
      ),
    );
  }
}
