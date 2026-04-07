import 'package:flutter/material.dart';

class LipaUtils {
  // 1. Email Validator (Para sa Sign In/Sign Up)
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  // 2. Password Validator (Minimum 6 characters)
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // 3. Name Validator (Para sa Sign Up)
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full name is required';
    }
    return null;
  }

  // 4. Custom SnackBar (Para sa Notifications/Alerts)
  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : const Color(0xFF800000), // Lipa Maroon
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // 5. Formatter para sa Lipa Emergency Numbers
  static String formatPhoneNumber(String phone) {
    // Halimbawa: tinatanggal ang spaces o dashes para sa dialer logic
    return phone.replaceAll(RegExp(r'[^0-9+]'), '');
  }
}