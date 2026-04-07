import 'package:url_launcher/url_launcher.dart';
import '../../core/utils.dart';

class EmergencyService {
  // 1. Function para sa pag-dial ng number
  static Future<void> callNumber(String phoneNumber) async {
    // Linisin muna ang number gamit ang utils na ginawa natin kanina
    final cleanNumber = LipaUtils.formatPhoneNumber(phoneNumber);
    final Uri launchUri = Uri(scheme: 'tel', path: cleanNumber);

    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        throw 'Could not launch dialer for $cleanNumber';
      }
    } catch (e) {
      print("Error calling hotline: $e");
    }
  }

  // 2. Future expansion: Function para sa SMS SOS Alert
  static Future<void> sendSOS(String message, List<String> recipients) async {
    // Dito pwedeng ilagay ang SMS logic sa susunod
    print("SOS Alert Sent: $message to $recipients");
  }
}