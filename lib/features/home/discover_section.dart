import 'package:flutter/material.dart';
import '../../widgets/info_card.dart';
import '../../core/constants.dart';

class DiscoverSection extends StatelessWidget {
  const DiscoverSection({super.key});

  // Dynamic list para madaling dagdagan ang content
  final List<Map<String, String>> landmarks = const [
    {'title': 'Lipa Lomi', 'cat': 'Famous Food','image': 'assets/images/places/lomi.png'},
    {'title': 'Cintai Corito','cat': 'Travel Destination','image': 'assets/images/places/cintia.png'},
    {'title': 'Beaches', 'cat': 'Resort', 'image': 'assets/images/places/beaches.png'},
    {'title': 'San Sebastian', 'cat': 'Historical Cathedral', 'image': 'assets/images/places/lipa_cathedral.png'},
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
        height: 220, // Tinaasan natin nang kaunti para kasya ang image at text
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 20),
          itemCount: landmarks.length,
          itemBuilder: (context, index) {
            return InfoCard(
              title: landmarks[index]['title']!,
              subtitle: landmarks[index]['cat']!,
              imagePath: landmarks[index]['image']!, // Ipinapasa ang path sa InfoCard
              onTap: () {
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