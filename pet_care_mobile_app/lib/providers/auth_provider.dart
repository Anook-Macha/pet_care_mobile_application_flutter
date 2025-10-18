import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pet_care_mobile_app/core/app_constants.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _mobileNumber;
  bool _isInitialized = false;

  bool get isLoggedIn => _isLoggedIn;
  String? get mobileNumber => _mobileNumber;
  bool get isInitialized => _isInitialized;

  AuthProvider() {
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _mobileNumber = prefs.getString('mobileNumber');
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> login(String mobileNumber, String otp) async {
    if (otp == AppConstants.universalOtp) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('mobileNumber', mobileNumber);
      _isLoggedIn = true;
      _mobileNumber = mobileNumber;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('mobileNumber');
    _isLoggedIn = false;
    _mobileNumber = null;
    notifyListeners();
  }
}
