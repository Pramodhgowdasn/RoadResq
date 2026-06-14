import 'package:flutter/material.dart';
import 'package:roadresq/core/constants/app_colors.dart';
import 'package:roadresq/routes.dart';
import 'package:roadresq/shared/widgets/info_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RoadResQ Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Text('Welcome back, Driver', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Your vehicle safety assistant is ready.', style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                InfoCard(title: 'Find Mechanic', icon: Icons.build, color: AppColors.primary, routeName: Routes.map),
                InfoCard(title: 'Tow Service', icon: Icons.local_shipping, color: AppColors.secondary, routeName: Routes.map),
                InfoCard(title: 'Fuel Station', icon: Icons.local_gas_station, color: AppColors.success, routeName: Routes.map),
                InfoCard(title: 'SOS', icon: Icons.warning_amber_rounded, color: AppColors.error, routeName: Routes.emergency),
              ],
            ),
            const SizedBox(height: 24),
            Text('Recent Requests', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)]),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Battery jump-start', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Mechanic en route, ETA 12 mins.', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Nearby Weather', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)]),
              padding: const EdgeInsets.all(18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Clear skies', style: TextStyle(fontWeight: FontWeight.w700)),
                  Text('25°C', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
