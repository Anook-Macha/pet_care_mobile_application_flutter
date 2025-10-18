import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pet_care_mobile_app/core/app_constants.dart';
import 'package:pet_care_mobile_app/core/app_routes.dart';
import 'package:pet_care_mobile_app/providers/auth_provider.dart';
import 'package:pet_care_mobile_app/providers/home_tab_provider.dart';
import 'package:pet_care_mobile_app/providers/home_screen_provider.dart';
import 'package:pet_care_mobile_app/providers/location_provider.dart';
import 'package:pet_care_mobile_app/providers/booking_tab_provider.dart';
import 'package:pet_care_mobile_app/providers/facility_deatils_provider.dart';
import 'package:pet_care_mobile_app/screens/facility_details_screen.dart';
import 'package:pet_care_mobile_app/screens/home_screen.dart';
import 'package:pet_care_mobile_app/screens/login_screen.dart';
import 'package:pet_care_mobile_app/screens/otp_screen.dart';
import 'package:pet_care_mobile_app/screens/splash_screen.dart';
import 'widgets/custom_theme_data.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HomeTabProvider()),
        ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => FacilityDetailsProvider()),
      ],
      child: const PetCareApp(),
    ),
  );
}

class PetCareApp extends StatelessWidget {
  const PetCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return MaterialApp(
      title: AppConstants.appName,
      theme: CustomThemeData.getThemeData(),
      debugShowCheckedModeBanner: false,
      home: _getInitialScreen(authProvider),
      routes: {
        AppRoutes.login: (_) => LoginScreen(),
        AppRoutes.otp: (_) => OTPScreen(),
        AppRoutes.home: (_) => HomeScreen(),
        AppRoutes.facilityDetails: (_) => FacilityDetailsScreen(),
      },
    );
  }

  Widget _getInitialScreen(AuthProvider authProvider) {
    // Show splash while checking login
    if (!authProvider.isInitialized) {
      return const SplashScreen();
    }

    // Redirect based on login state
    return authProvider.isLoggedIn ? HomeScreen() : LoginScreen();
  }
}
