import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'emergency_highlights.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Services", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppConstants.lipaMaroon,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const EmergencyHighlights(),
            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Quick Contact", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            _buildContactTile(Icons.local_fire_department, "Fire Station", "043-XXX-XXXX"),
            _buildContactTile(Icons.local_police, "Police Station", "043-YYY-YYYY"),

            const SizedBox(height: 30),

            // DITO NATIN ILALAGAY ANG LOCATION CARD SA BABA
            _buildLocationCard(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // BAGONG WIDGET PARA SA LOCATION CARD
  Widget _buildLocationCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF6F5), // Light cream background base sa image
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          // Header: Icon + Text
          Row(
            children: [
              Icon(Icons.track_changes, color: Colors.red.shade900, size: 20),
              const SizedBox(width: 10),
              const Text(
                "Broadcasting Your Location",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // Map Placeholder
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(15),
              image: const DecorationImage(
                // Palitan mo ito ng real map image or asset sa future
                image: NetworkImage('https://static-maps.yandex.ru/1.x/?lang=en_US&ll=121.1600,13.9413&z=14&l=map&size=450,150'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              // Yung Maroon Dot sa gitna
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  width: 15,
                  height: 15,
                  decoration: const BoxDecoration(
                    color: AppConstants.lipaMaroon,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),

          // Address Text
          const Text(
            "Calle J.P. Laurel, Lipa City, Batangas",
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(IconData icon, String title, String phone) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppConstants.lipaMaroon.withOpacity(0.1),
        child: Icon(icon, color: AppConstants.lipaMaroon),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(phone),
      trailing: const Icon(Icons.call, color: Colors.green),
    );
  }
}