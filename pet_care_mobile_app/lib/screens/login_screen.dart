import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/core/app_routes.dart';
import 'package:pet_care_mobile_app/widgets/app_logo.dart';
import 'package:pet_care_mobile_app/widgets/reusable_elevated_button.dart';

import '../core/app_strings.dart';

class LoginScreen extends StatelessWidget {
  final _phoneController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppLogo(),
            const SizedBox(height: 20),
            const Text(AppStrings.enterMobieNo, style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: AppStrings.mobieNo,
                prefixText: AppStrings.defaultCountryCode,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            ReusableElevatedButton(
              onPressed: () {
                if (_phoneController.text.isNotEmpty) {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.otp,
                    arguments: _phoneController.text,
                  );
                }
              },
              label: AppStrings.sendOtp,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
