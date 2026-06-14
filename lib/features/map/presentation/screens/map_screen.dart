import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  static const _initialCamera = CameraPosition(target: LatLng(28.6139, 77.2090), zoom: 12);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby Assistance')),
      body: GoogleMap(
        initialCameraPosition: _initialCamera,
        myLocationEnabled: true,
        mapType: MapType.normal,
      ),
    );
  }
}
