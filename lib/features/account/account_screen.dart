import 'package:flutter/material.dart';
import 'profile_section.dart';
import '../../core/constants.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("My Account"),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Gagamit ng profile section widget
            const ProfileSection(
              name: "Reign Joice",
              email: "reignjoice@example.com",
            ),
            
            const SizedBox(height: 20),
            
            // Settings List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildAccountItem(Icons.edit, "Edit Profile", () {}),
                  _buildAccountItem(Icons.history, "Service Requests", () {}),
                  _buildAccountItem(Icons.notifications_outlined, "Notification Settings", () {}),
                  _buildAccountItem(Icons.security, "Privacy & Security", () {}),
                  const Divider(height: 40),
                  _buildAccountItem(Icons.help_outline, "Help & Support", () {}),
                  _buildAccountItem(Icons.logout, "Logout", () {
                    // Maglagay ng logout logic dito sa future
                  }, isLogout: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountItem(IconData icon, String title, VoidCallback onTap, {bool isLogout = false}) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: isLogout ? Colors.red : AppConstants.lipaMaroon),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isLogout ? Colors.red : Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}