import 'package:flutter/material.dart';
import 'step1_classification.dart';
import 'step2_details.dart';
import 'step3_location.dart';
import 'step4_review.dart';

class PermitPortal extends StatefulWidget {
  const PermitPortal({super.key});

  @override
  State<PermitPortal> createState() => _PermitPortalState();
}

class _PermitPortalState extends State<PermitPortal> {
  int currentStep = 1;

  // 1. DYNAMIC DATA VARIABLES
  String selectedType = "Residential - Standard"; // Default selection para sa Step 1
  final TextEditingController nameController = TextEditingController();
  final TextEditingController locationController = TextEditingController(text: "143 Lipa City");

  // 2. GETTER PARA SA PAGES
  // Ginagamit ang 'get' para laging updated ang data na ipinapasa sa bawat screen
  List<Widget> get _pages => [
    Step1Classification(
      currentSelection: selectedType,
      onSelect: (type) {
        setState(() {
          selectedType = type;
        });
      },
    ),
    Step2Details(controller: nameController),
    Step3Location(controller: locationController),
    Step4Review(
      name: nameController.text,
      location: locationController.text,
      type: selectedType,
    ),
  ];

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text("Submission Successful",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        content: Text(
          "Thank you, ${nameController.text}!\nYour application for $selectedType has been formally submitted.\n\nReference ID: LP-2026-8829",
          textAlign: TextAlign.center,
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF660000)),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text("RETURN TO DASHBOARD", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF660000),
        elevation: 0,
        title: const Text("SOVEREIGN PERMITS",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        leading: const Icon(Icons.shield, color: Colors.white),
      ),
      body: Column(
        children: [
          // HEADER SECTION WITH PROGRESS BAR
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            color: const Color(0xFF660000),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("OFFICIAL APPLICATION PORTAL",
                    style: TextStyle(color: Colors.white60, fontSize: 10)),
                const Text("New Permit\nRequest",
                    style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                LinearProgressIndicator(
                  value: currentStep / 4,
                  backgroundColor: Colors.white12,
                  color: Colors.redAccent,
                ),
                const SizedBox(height: 8),
                Text("Step $currentStep of 4",
                    style: const TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ),

          // MAIN CONTENT AREA
          Expanded(
            child: _pages[currentStep - 1],
          ),

          // NAVIGATION BUTTONS
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => currentStep > 1 ? setState(() => currentStep--) : Navigator.pop(context),
                    child: Text(currentStep == 1 ? "CANCEL" : "BACK",
                        style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF660000),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      // FORM VALIDATION PARA SA STEP 2
                      if (currentStep == 2 && nameController.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Please enter your Full Legal Name")),
                        );
                      } else if (currentStep < 4) {
                        setState(() => currentStep++);
                      } else {
                        _showSuccessDialog();
                      }
                    },
                    child: Text(
                      currentStep == 4 ? "SUBMIT" : "CONTINUE",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}