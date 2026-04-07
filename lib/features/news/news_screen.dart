import 'package:flutter/material.dart';
import 'news_card.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Listahan ng Balita sa Lipa City
    final List<Map<String, String>> lipaNews = [
      {
        "title": "Lipa City Fiesta 2026 Update",
        "content": "Handa na ang lokal na pamahalaan para sa selebrasyon ni San Sebastian ngayong buwan.",
        "date": "Apr 08, 2026",
        "tag": "Events"
      },
      {
        "title": "Lomi Festival: Best Lomi Search",
        "content": "Sino kaya ang susunod na tatanghalin na pinakamasarap na lomi sa buong Lipa?",
        "date": "Apr 10, 2026",
        "tag": "Tourism"
      },
      {
        "title": "Road Maintenance in Ayala Highway",
        "content": "Inaasahan ang dagsa ng sasakyan dahil sa ginagawang pagsasaayos ng kalsada.",
        "date": "Apr 12, 2026",
        "tag": "Alert"
      },
      {
        "title": "Free Medical Check-up: Brgy. Marawoy",
        "content": "Makiisa sa darating na Medical Mission para sa libreng konsultasyon at gamot.",
        "date": "Apr 15, 2026",
        "tag": "Health"
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Light grey background para lutang ang cards
      appBar: AppBar(
        title: const Text(
          "Lipa City News",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
        itemCount: lipaNews.length,
        itemBuilder: (context, index) {
          return NewsCard(
            title: lipaNews[index]['title']!,
            content: lipaNews[index]['content']!,
            date: lipaNews[index]['date']!,
            tag: lipaNews[index]['tag']!,
          );
        },
      ),
    );
  }
}