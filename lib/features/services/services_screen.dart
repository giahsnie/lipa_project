import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'service_detail.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Listahan ng mga Serbisyo sa Lipa
    final List<Map<String, dynamic>> services = [
      {"name": "Business Permit", "icon": Icons.business_center, "color": Colors.blue},
      {"name": "Real Property Tax", "icon": Icons.home_work, "color": Colors.orange},
      {"name": "Health Certificate", "icon": Icons.medical_information, "color": Colors.green},
      {"name": "Birth Certificate", "icon": Icons.child_care, "color": Colors.pink},
      {"name": "Cedula (CCT)", "icon": Icons.description, "color": Colors.purple},
      {"name": "Job Placement", "icon": Icons.work, "color": Colors.teal},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("City Services", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Dalawang column
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 1.1,
        ),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceDetail(
                    serviceName: service['name'],
                    icon: service['icon'],
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(service['icon'], size: 40, color: AppConstants.lipaMaroon),
                  const SizedBox(height: 12),
                  Text(
                    service['name'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}