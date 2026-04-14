import 'package:flutter/material.dart';

// Siguraduhin na ang pangalan dito ay Step2Details
// dahil ito ang tinatawag natin sa permit_portal.dart
class Step2Details extends StatelessWidget {
  final TextEditingController controller;

  const Step2Details({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          "Application Details",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          "Please provide accurate personal information.",
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
        const SizedBox(height: 30),

        // FULL LEGAL NAME
        _buildTextField(
          label: "FULL LEGAL NAME",
          hint: "e.g. Juan Dela Cruz",
          controller: controller, // Importante ito para mawala ang error sa validation
        ),

        _buildTextField(
          label: "NATIONAL ID / PASSPORT",
          hint: "ID-000-00-0000",
        ),

        _buildTextField(
          label: "CONTACT EMAIL",
          hint: "stef@gmail.com",
        ),

        _buildTextField(
          label: "TELEPHONE NUMBER",
          hint: "09XX XXX XXXX",
        ),

        const SizedBox(height: 20),

        const Text(
          "PERMIT PURPOSE",
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black54),
        ),
        const SizedBox(height: 10),
        TextField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Describe the intended activity...",
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  // Helper function para sa text fields
  Widget _buildTextField({
    required String label,
    required String hint,
    TextEditingController? controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black54)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black12)),
              focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF660000))),
            ),
          ),
        ],
      ),
    );
  }
}