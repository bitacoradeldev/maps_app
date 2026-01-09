import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  GoogleMapController? _controller;
  final CameraPosition _initialPosition = CameraPosition(target: LatLng(37.7749, -122.4194)); // San Francisco
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBar(title: const Text('Map Screen')),
            Expanded(child: GoogleMap(initialCameraPosition: _initialPosition)),
          ],
        ),
      ),
    );
  }
}
