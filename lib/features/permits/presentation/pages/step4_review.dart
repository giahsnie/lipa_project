import 'package:flutter/material.dart';

class Step4Review extends StatelessWidget {
  final String name;     // Mula sa Step 2
  final String location; // Mula sa Step 3
  final String type;     // Mula sa Step 1

  const Step4Review({
    super.key,
    required this.name,
    required this.location,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          "Review Application",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          "Verify all details before formal submission.",
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
        const SizedBox(height: 30),

        // SECTION 01 / TYPE (Dynamic mula sa Step 1)
        _buildReviewCard(
          "SECTION 01 / TYPE",
          Text(
            type,
            style: const TextStyle(
              color: Color(0xFF660000),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),

        // SECTION 02 / IDENTITY (Dynamic mula sa Step 2)
        _buildReviewCard(
          "SECTION 02 / IDENTITY",
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name.isEmpty ? "No Name Provided" : name.toUpperCase(),
                style: const TextStyle(
                  color: Color(0xFF660000),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "ID: AUTH-8829-XPL",
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
            ],
          ),
        ),

        // SECTION 03 / LOCUS (Dynamic mula sa Step 3)
        _buildReviewCard(
          "SECTION 03 / LOCUS",
          Text(
            location.isEmpty ? "No Location Provided" : location,
            style: const TextStyle(
              color: Color(0xFF660000),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Certification Checkbox
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 24,
              width: 24,
              child: Checkbox(
                value: true,
                onChanged: (val) {},
                activeColor: const Color(0xFF660000),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                "I certify that all information provided is accurate and subject to the National Regulatory Privacy Act.",
                style: TextStyle(fontSize: 12, color: Colors.black87),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Helper widget para sa mga review boxes (Section Cards)
  Widget _buildReviewCard(String label, Widget content) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black26,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          content,
        ],
      ),
    );
  }
}