import 'package:flutter/material.dart';

class HighlightsSection extends StatelessWidget {
  const HighlightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Community Highlights",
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
              // 1. MALAKING CARD SA KALIWA (Lipa Fiesta)
              Expanded(
                flex: 1,
                child: Container(
                  height: 280,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD48B7E), // Muted Peach/Maroon base
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Stack(
                    children: [
                      // --- BACKGROUND IMAGE ---
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Container(
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              // Tinatawag natin ang image mula sa assets
                              image: AssetImage('assets/images/events.png'),
                              fit: BoxFit.cover, // Para mapuno ang buong screen
                              opacity: 0.5, // 50% opacity para masreadable ang text
                            ),
                          ),
                        ),
                      ),

                      // --- CONTENT (Sa ibabaw ng background at overlay) ---
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Lipa\nFiesta\n2026",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "UPCOMING\nEVENTS",
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 15),

              // 2. DALAWANG MALIIT NA CARDS SA KANAN
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    // TOP RIGHT: ANNOUNCEMENTS
                    _buildSmallCard(
                      label: "ANNOUNCEMENTS",
                      labelColor: Colors.red.shade900,
                      title: "Lipa City News Update",
                      icon: Icons.campaign,
                      iconBg: Colors.red.shade900,
                    ),

                    const SizedBox(height: 15),

                    // BOTTOM RIGHT: WEATHER
                    _buildSmallCard(
                      label: "WEATHER",
                      labelColor: Colors.blue.shade900,
                      title: "Sunny, 31°C in Lipa City",
                      icon: Icons.wb_sunny,
                      iconBg: Colors.blue.shade900,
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

  // Helper widget para sa maliliit na cards sa kanan
  Widget _buildSmallCard({
    required String label,
    required Color labelColor,
    required String title,
    required IconData icon,
    required Color iconBg,
  }) {
    return Container(
      height: 132.5, // Para pantay ang total height sa malaking card
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5), // Light grey background
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: iconBg,
                child: Icon(icon, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: labelColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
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