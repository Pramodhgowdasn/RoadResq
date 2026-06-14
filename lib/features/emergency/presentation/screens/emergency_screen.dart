import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  Future<void> _callEmergency() async {
    final uri = Uri.parse('tel:112');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _sendSmsAlert() async {
    final message = Uri.encodeComponent(
      'Emergency Alert from RoadResQ.\nI need assistance.\nMy current location:\n[Google Maps Link]\nPlease contact me immediately.',
    );
    final uri = Uri.parse('sms:?body=$message');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency SOS')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Text('One tap to alert your emergency contacts and request help.', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _sendSmsAlert,
              icon: const Icon(Icons.sms),
              label: const Text('Send SMS Alert'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, minimumSize: const Size.fromHeight(56)),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _callEmergency,
              icon: const Icon(Icons.call),
              label: const Text('Call Emergency Services'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent, minimumSize: const Size.fromHeight(56)),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share_location),
              label: const Text('Share Live Location'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, minimumSize: const Size.fromHeight(56)),
            ),
          ],
        ),
      ),
    );
  }
}
