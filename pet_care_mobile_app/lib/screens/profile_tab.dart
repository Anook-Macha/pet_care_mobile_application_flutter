import 'package:flutter/material.dart';
import 'package:pet_care_mobile_app/core/app_routes.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  child: const Icon(Icons.person, size: 50),
                ),
                Divider(),
                Text('Mobile Number: ${authProvider.mobileNumber ?? 'N/A'}'),

                SizedBox(height: 100),
                ElevatedButton(
                  onPressed: () {
                    authProvider.logout();
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                  child: const Text('Logout'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
