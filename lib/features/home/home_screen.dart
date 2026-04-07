import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'discover_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lipa City Connect"),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Welcome Header (Maroon Banner)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: AppConstants.lipaMaroon,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello, Lipeño!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "What can we help you with today?",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 2. Discover Lipa Section (Horizontal Scroll)
            const DiscoverSection(),

            const SizedBox(height: 30),

            // 3. Government Services Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Government Services",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.lipaMaroon,
                ),
              ),
            ),
            
            const SizedBox(height: 15),

            // Services Grid (4 icons per row)
            GridView.count(
              shrinkWrap: true, // Para gumana sa loob ng ScrollView
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildServiceIcon(Icons.business_center, "Permits"),
                _buildServiceIcon(Icons.home_work, "Taxes"),
                _buildServiceIcon(Icons.assignment_ind, "Registry"),
                _buildServiceIcon(Icons.health_and_safety, "Health"),
              ],
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Helper Widget para sa Icons
  Widget _buildServiceIcon(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: AppConstants.lipaMaroon.withOpacity(0.1),
          child: Icon(icon, color: AppConstants.lipaMaroon),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}