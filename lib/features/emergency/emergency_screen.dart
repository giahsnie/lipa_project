import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants.dart';
// Siguraduhin na ang custom_button.dart ay nasa lib/widgets/ folder
import '../../widgets/custom_button.dart'; 
import 'emergency_service.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Hotlines"),
        backgroundColor: AppConstants.lipaMaroon,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Warning Banner
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.red),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "In case of life-threatening emergencies, please call the hotlines below immediately.",
                      style: TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),

            // Emergency Cards
            _buildEmergencyCard(
              context,
              "Lipa City PNP (Police)",
              AppConstants.pnpHotline,
              Icons.local_police,
            ),
            
            _buildEmergencyCard(
              context,
              "BFP Lipa (Fire Department)",
              AppConstants.bfpHotline,
              Icons.fire_truck,
            ),
            
            _buildEmergencyCard(
              context,
              "CDRRMO (Rescue/Ambulance)",
              AppConstants.cdrrmoHotline,
              Icons.medical_services,
            ),

            const SizedBox(height: 30),

            // SOS Button (Gagamit ng LipaButton kung yan ang pangalan sa custom_button.dart)
            LipaButton(
              text: "SEND SOS ALERT",
              icon: Icons.emergency_share,
              onPressed: () {
                print("Sending SOS Alert...");
              },
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Emergency Card Widget
  Widget _buildEmergencyCard(BuildContext context, String name, String number, IconData icon) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: AppConstants.lipaMaroon.withOpacity(0.1),
          child: Icon(icon, color: AppConstants.lipaMaroon),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(number),
        trailing: IconButton(
          icon: const Icon(Icons.phone_forwarded, color: Colors.green),
          onPressed: () => EmergencyService.callNumber(number), 
        ),
      ),
    );
  }
}