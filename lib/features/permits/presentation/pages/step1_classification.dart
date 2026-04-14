import 'package:flutter/material.dart';

class Step1Classification extends StatelessWidget {
  final String currentSelection;
  final Function(String) onSelect;

  const Step1Classification({
    super.key,
    required this.currentSelection,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          "Classification",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          "Select the primary category for your permit. Each classification requires specific documentation.",
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
        const SizedBox(height: 30),

        // 1. RESIDENTIAL CARD
        _buildClassificationCard(
          icon: Icons.home,
          title: "Residential",
          badge: "STANDARD",
          badgeColor: Colors.red.shade50,
          badgeTextColor: Colors.red,
          typeValue: "Residential - Standard",
        ),

        // 2. COMMERCIAL CARD
        _buildClassificationCard(
          icon: Icons.business,
          title: "Commercial",
          badge: "HIGH PRIORITY",
          badgeColor: Colors.grey.shade100,
          badgeTextColor: Colors.black54,
          typeValue: "Commercial - High Priority",
        ),

        // 3. SPECIAL EVENT CARD
        _buildClassificationCard(
          icon: Icons.calendar_today,
          title: "Special Event",
          badge: "TEMPORARY",
          badgeColor: Colors.blue.shade50,
          badgeTextColor: Colors.blue,
          typeValue: "Special Event - Temporary",
        ),
      ],
    );
  }

  // Helper widget para sa selectable cards
  Widget _buildClassificationCard({
    required IconData icon,
    required String title,
    required String badge,
    required Color badgeColor,
    required Color badgeTextColor,
    required String typeValue,
  }) {
    // Check kung ito ba ang kasalukuyang naka-select
    final bool isSelected = currentSelection == typeValue;

    return GestureDetector(
      onTap: () => onSelect(typeValue), // Ipinapasa ang value sa PermitPortal
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          // Nagbabago ang border color kapag naka-select
          border: Border.all(
            color: isSelected ? const Color(0xFF660000) : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: const Color(0xFF660000).withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            // Icon Circle
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? const Color(0xFF660000) : Colors.black87,
              ),
            ),
            const SizedBox(width: 16),
            // Title and Badge
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          badge,
                          style: TextStyle(
                            color: badgeTextColor,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    "Select this for permit processing.",
                    style: TextStyle(color: Colors.black38, fontSize: 12),
                  ),
                ],
              ),
            ),
            // Arrow Icon
            Icon(
              Icons.chevron_right,
              color: isSelected ? const Color(0xFF660000) : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}