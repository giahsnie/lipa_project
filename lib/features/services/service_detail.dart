import 'package:flutter/material.dart';
import '../../core/constants.dart';

class ServiceDetail extends StatelessWidget {
  final String serviceName;
  final IconData icon;

  const ServiceDetail({
    super.key,
    required this.serviceName,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(serviceName)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(icon, size: 80, color: AppConstants.lipaMaroon),
            ),
            const SizedBox(height: 20),
            Text(
              "How to apply for $serviceName",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 30),
            const Text(
              "Requirements:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppConstants.lipaMaroon),
            ),
            const SizedBox(height: 10),
            _buildRequirementItem("Valid Government ID"),
            _buildRequirementItem("Proof of Residency (Brgy. Clearance)"),
            _buildRequirementItem("Accomplished Application Form"),
            const SizedBox(height: 30),
            const Text(
              "Steps:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppConstants.lipaMaroon),
            ),
            const SizedBox(height: 10),
            _buildStepItem(1, "Submit requirements at City Hall Window 1."),
            _buildStepItem(2, "Wait for verification and assessment."),
            _buildStepItem(3, "Pay the necessary fees at the Treasury."),
            _buildStepItem(4, "Claim your document/permit."),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 18, color: Colors.green),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildStepItem(int step, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: AppConstants.lipaMaroon,
            child: Text(step.toString(), style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}