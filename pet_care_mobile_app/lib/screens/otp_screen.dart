import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/core/app_colors.dart';
import 'package:pet_care_mobile_app/core/app_routes.dart';
import 'package:pet_care_mobile_app/widgets/reusable_elevated_button.dart';
import 'package:provider/provider.dart';

import '../core/app_strings.dart';
import '../providers/auth_provider.dart';

class OTPScreen extends StatelessWidget {
  final _otpController = TextEditingController();

  OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String mobileNumber = ModalRoute.settingsOf(context)?.arguments as String;
    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.white,),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${AppStrings.otpSentTo} $mobileNumber'),
            const SizedBox(height: 20),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: const InputDecoration(
                labelText: AppStrings.enterSixDigitOtp,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ReusableElevatedButton(
              onPressed: () async {
                final authProvider = context.read<AuthProvider>();
                await authProvider.login(mobileNumber, _otpController.text);
                if (authProvider.isLoggedIn) {
                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home,(route) => false,);
                  }
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(AppStrings.invalidOtp)),
                    );
                  }
                }
              },
              width: double.infinity,
              label:AppStrings.verifyOtp,
            ),
          ],
        ),
      ),
    );
  }
}
