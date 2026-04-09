import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'features/emergency/emergency_screen.dart';
import 'features/account/account_screen.dart';
import 'features/emergency/emergency_screen.dart';
import 'features/account/profile_section.dart'; //1. DAPAT MAY IMPORT NA GANITO
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // 2. DAPAT GANITO ANG LAMAN NG LISTAHAN
  final List<Widget> _screens = [
    const HomeScreen(),
    const EmergencyScreen(),
    const AccountScreen(), // <--- Siguraduhin na hindi ito 'Text' kundi 'AccountScreen()'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.emergency), label: "Emergency"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
    );
  }
}