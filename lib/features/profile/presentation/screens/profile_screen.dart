import 'package:flutter/material.dart';
import 'package:roadresq/core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(radius: 44, child: Icon(Icons.person, size: 44)),
            const SizedBox(height: 20),
            const Text('Jane Doe', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Vehicle: Sedan • Emergency: +91 98765 43210'),
            const SizedBox(height: 32),
            ListTile(
              leading: const Icon(Icons.directions_car),
              title: const Text('Vehicle Type'),
              subtitle: const Text('Car'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.bloodtype),
              title: const Text('Blood Group'),
              subtitle: const Text('O+'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Emergency Contact'),
              subtitle: const Text('+91 98765 43210'),
            ),
          ],
        ),
      ),
    );
  }
}
