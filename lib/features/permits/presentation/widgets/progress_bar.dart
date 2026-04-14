import 'package:flutter/material.dart';

class PermitProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const PermitProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 4,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: currentStep / totalSteps,
              backgroundColor: Colors.white24,
              color: Colors.redAccent,
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          "Step $currentStep of $totalSteps",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
        ),
      ],
    );
  }
}