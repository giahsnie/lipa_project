import 'package:flutter/material.dart';
import '../../core/constants.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        // Profile Picture with Verified Badge
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(4), // White border effect
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10),
                ],
              ),
              child: const CircleAvatar(
                radius: 55,
                backgroundColor: Colors.grey, // Fallback color
                // Dito natin ilalagay ang iyong in-upload na image
                backgroundImage: AssetImage('assets/images/user.png'),
              ),
            ),
            // Verified Badge (Maroon circle with check)
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: AppConstants.lipaMaroon,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 15),
            ),
          ],
        ),
        const SizedBox(height: 15),
        // Name and ID
        const Text(
          "Juan Dela Cruz",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppConstants.lipaMaroon,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "Verified Resident • ID: 1947-LIPA",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}