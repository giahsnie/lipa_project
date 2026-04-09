import 'package:flutter/material.dart';
import '../../core/constants.dart';

class EmergencyHighlights extends StatelessWidget {
  const EmergencyHighlights({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Emergency Alerts",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. MALAKING CARD SA KALIWA (Hotline)
              Expanded(
                flex: 1,
                child: Container(
                  height: 280,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppConstants.lipaMaroon,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: AppConstants.lipaMaroon.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white24,
                        child: Icon(Icons.phone_in_talk, color: Colors.white),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "911\nLipa\nHotline",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "ONE-TAP DIAL",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 15),

              // 2. DALAWANG MALIIT NA CARDS SA KANAN (Hospitals & Weather)
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    _buildSmallCard(
                      label: "HOSPITALS",
                      title: "3 Centers with ICU availability",
                      icon: Icons.local_hospital,
                      color: Colors.redAccent,
                    ),
                    const SizedBox(height: 15),
                    _buildSmallCard(
                      label: "WEATHER",
                      title: "Heavy Rain Expected at 3 PM",
                      icon: Icons.thunderstorm,
                      color: Colors.blueAccent,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper function para sa maliliit na cards
  Widget _buildSmallCard({
    required String label,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      height: 132.5,
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}