import 'package:flutter/material.dart';

class TroubleshootingScreen extends StatelessWidget {
  const TroubleshootingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final articles = [
      {'title': 'Car Overheating', 'summary': 'Manage engine temperature with coolant checks.'},
      {'title': 'Battery Issues', 'summary': 'Inspect battery terminals and charge levels.'},
      {'title': 'Flat Tyre', 'summary': 'Use a spare tyre or call roadside assistance.'},
      {'title': 'Fuel Problem', 'summary': 'Check fuel gauge and nearby pump availability.'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Troubleshooting Assistant')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: articles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final item = articles[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(item['summary']!, style: const TextStyle(color: Colors.black54)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
