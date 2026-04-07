import 'package:flutter/material.dart';
import '../../widgets/info_card.dart';
import '../../core/constants.dart';

class DiscoverSection extends StatelessWidget {
  const DiscoverSection({super.key});

  // Dynamic list para madaling dagdagan ang content
  final List<Map<String, String>> landmarks = const [
    {'title': 'Lipa Lomi', 'cat': 'Famous Food'},
    {'title': 'Cintai Corito', 'cat': 'Travel Destination'},
    {'title': 'The Farm', 'cat': 'Wellness Resort'},
    {'title': 'San Sebastian', 'cat': 'Historical Cathedral'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Discover Lipa",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppConstants.lipaMaroon,
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 180, // Height ng info cards
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20),
            itemCount: landmarks.length,
            itemBuilder: (context, index) {
              return InfoCard(
                title: landmarks[index]['title']!,
                subtitle: landmarks[index]['cat']!,
                onTap: () {
                  // Dito ilalagay ang navigation sa future
                  print("Opening ${landmarks[index]['title']}");
                },
              );
            },
          ),
        ),
      ],
    );
  }
}