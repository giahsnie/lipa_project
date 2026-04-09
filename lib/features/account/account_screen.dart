import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'profile_section.dart'; // Import the header section

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40), // Spacing from status bar

            // 1. PROFILE SECTION
            const ProfileSection(),

            const SizedBox(height: 30),

            // 2. SERVICE ACTIVITY (Bento Cards from your screenshot)
            _buildSectionHeader("Service Activity"),
            _buildActivityCard(
              title: "Business Permit Application",
              sub: "Reference #LP-2023-8842",
              status: "IN REVIEW",
              statusColor: Colors.blue.shade50,
              statusTextColor: Colors.blue.shade900,
              progress: 0.6,
            ),
            _buildActivityCard(
              title: "Real Property Tax Payment",
              sub: "Annual Payment 2024",
              status: "COMPLETED",
              statusColor: Colors.green.shade50,
              statusTextColor: Colors.green.shade900,
              progress: 1.0,
            ),

            const SizedBox(height: 25),

            // 3. ACCOUNT SETTINGS (List Style)
            _buildSectionHeader("Account Settings"),
            _buildSettingsTile(Icons.person_outline, "Personal Info"),
            _buildSettingsTile(Icons.shield_outlined, "Security"),
            _buildSettingsTile(Icons.notifications_none, "Notifications"),

            const SizedBox(height: 25),

            // 4. SUPPORT (Two-column Bento Style)
            _buildSectionHeader("Support"),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _buildSupportCard(
                        "Contact City Hall",
                        Icons.headset_mic_outlined,
                        AppConstants.lipaMaroon,
                        Colors.white
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildSupportCard(
                        "Frequently Asked Questions",
                        Icons.help_outline,
                        const Color(0xFFF5F5F5),
                        Colors.black87
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 5. SIGN OUT
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppConstants.lipaMaroon),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: const Text(
                  "Sign Out",
                  style: TextStyle(color: AppConstants.lipaMaroon, fontWeight: FontWeight.bold)
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "LIPA CONNECT V2.4.1 (STABLE)",
              style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- REUSABLE COMPONENTS FOR THIS SCREEN ---

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          if (title == "Service Activity")
            Text("View All", style: TextStyle(color: AppConstants.lipaMaroon, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActivityCard({required String title, required String sub, required String status, required Color statusColor, required Color statusTextColor, required double progress}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF6F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(10)),
                child: Text(status, style: TextStyle(color: statusTextColor, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 15),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.black12,
            color: AppConstants.lipaMaroon,
            minHeight: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 25),
      onTap: () {},
    );
  }

  Widget _buildSupportCard(String title, IconData icon, Color bg, Color text) {
    return Container(
      height: 110,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: text),
          Text(title, style: TextStyle(color: text, fontWeight: FontWeight.bold, fontSize: 13)),
        ],
      ),
    );
  }
}