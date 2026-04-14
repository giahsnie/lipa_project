import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'discover_section.dart';
import 'highlights_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. WELCOME BANNER (No changes here)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(25, 60, 25, 40),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/wel.png'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black54,
                    BlendMode.darken,
                  ),
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Mabuhay, Lipeño!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "What can we help you today?",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            const HighlightsSection(),
            const SizedBox(height: 35),
            const DiscoverSection(),
            const SizedBox(height: 35),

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

            const SizedBox(height: 20),

            // 2. GRIDVIEW WITH NAVIGATION
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              mainAxisSpacing: 20,
              children: [
                // Dinagdag ang context sa bawat icon
                _buildServiceIcon(context, Icons.business_center_outlined, "Permits"),
                _buildServiceIcon(context, Icons.home_work_outlined, "Taxes"),
                _buildServiceIcon(context, Icons.assignment_ind_outlined, "Registry"),
                _buildServiceIcon(context, Icons.health_and_safety_outlined, "Health"),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // 3. UPDATED HELPER WIDGET WITH ONTAP LOGIC
  Widget _buildServiceIcon(BuildContext context, IconData icon, String label) {
    return InkWell(
      onTap: () {
        if (label == "Permits") {
          // Ito yung navigation logic gamit yung route name sa main.dart
          Navigator.pushNamed(context, '/permits');
        } else {
          // Placeholder para sa ibang icons
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("$label service is coming soon!")),
          );
        }
      },
      borderRadius: BorderRadius.circular(15),
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppConstants.lipaMaroon.withOpacity(0.1),
            child: Icon(icon, color: AppConstants.lipaMaroon),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}