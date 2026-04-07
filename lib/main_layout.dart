import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'features/emergency/emergency_screen.dart';
import 'features/news/news_screen.dart'; // Siguraduhin na nagawa mo na itong file
import 'core/constants.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // Listahan ng mga screens na lalabas sa bawat tab
  final List<Widget> _screens = [
    const HomeScreen(),
    const NewsScreen(),
    const EmergencyScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppConstants.lipaMaroon,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed, // Pinapanatiling steady ang icons
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'News',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emergency),
            label: 'SOS',
          ),
        ],
      ),
    );
  }
}