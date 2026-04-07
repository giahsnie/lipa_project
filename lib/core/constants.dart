import 'package:flutter/material.dart';

class AppConstants {
  // 1. Theme Colors
  static const Color lipaMaroon = Color(0xFF800000);
  static const Color lipaGold = Color(0xFFFFD700); // Optional: para sa accents

  // 2. Government Contact Numbers (Lipa City)
  static const String pnpHotline = "0998-598-5711";
  static const String bfpHotline = "(043) 756-1234";
  static const String cdrrmoHotline = "0917-123-4567";
}

// 3. Reusable Button Widget (LipaButton)
class LipaButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isSecondary;

  const LipaButton({
    super.key, 
    required this.text, 
    required this.onPressed, 
    this.isSecondary = false
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSecondary ? Colors.white : AppConstants.lipaMaroon,
          foregroundColor: isSecondary ? AppConstants.lipaMaroon : Colors.white,
          side: const BorderSide(color: AppConstants.lipaMaroon, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: onPressed,
        child: Text(
          text, 
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
        ),
      ),
    );
  }
}