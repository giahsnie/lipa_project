import 'package:flutter/material.dart';

class Step3Location extends StatelessWidget {
  final TextEditingController controller; // Tinatanggap ang controller mula sa PermitPortal

  const Step3Location({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // MAP SECTION
        Expanded(
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('assets/images/map_placeholder.png'), // Siguraduhin na may asset ka nito
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(Icons.location_on, size: 50, color: Color(0xFF660000)),
                ),
                // Overlay text para magmukhang hi-tech
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.black54,
                    child: const Text(
                      "GPS SIGNAL: STABLE",
                      style: TextStyle(color: Colors.white, fontSize: 8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ADDRESS DETAILS SECTION
        Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                  "SELECTED SITE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                    fontSize: 11,
                    letterSpacing: 1.1,
                  )
              ),
              const SizedBox(height: 8),

              // DYNAMIC ADDRESS FIELD
              TextField(
                controller: controller, // Dito nakakabit ang data na mapupunta sa Step 4
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  hintText: "Enter complete address...",
                  hintStyle: TextStyle(color: Colors.grey.shade300),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),

              const Divider(height: 30),

              // COORDINATES (Gaya ng nasa design mo)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildCoordinate("LATITUDE", "13.9419° N"),
                  _buildCoordinate("LONGITUDE", "121.1644° E"),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ],
    );
  }

  // Helper para sa coordinates para malinis ang code
  Widget _buildCoordinate(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 9, color: Colors.black38, fontWeight: FontWeight.bold)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}