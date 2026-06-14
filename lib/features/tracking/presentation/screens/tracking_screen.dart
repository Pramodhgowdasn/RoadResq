import 'package:flutter/material.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Request Tracking')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Service status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 18),
            const Text('Mechanic: Ali Auto Repair'),
            const SizedBox(height: 8),
            const Text('ETA: 10 minutes'),
            const SizedBox(height: 24),
            LinearProgressIndicator(value: 0.6, color: Colors.greenAccent.shade700),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.call),
              label: const Text('Contact Mechanic'),
            ),
          ],
        ),
      ),
    );
  }
}
