import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // ignore: unused_field
  GoogleMapController? _controller;
  final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(37.80588127308404, -122.47692363236199),
  ); // San Francisco

  final Set<Marker> _markers = {
    Marker(
      markerId: MarkerId('San Francisco'),
      position: LatLng(37.80588127308404, -122.47692363236199),
      infoWindow: InfoWindow(title: 'San Francisco'),
    ),
  };

  void addMarker(LatLng latLng) async {
    TextEditingController textController = TextEditingController();

    String? title = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Enter Marker Title'),
          content: TextField(
            controller: textController,
            decoration: InputDecoration(hintText: 'Marker Title...'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: Text('Cancel', style: TextStyle(fontSize: 16.sp)),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(textController.text),
              child: Text('OK', style: TextStyle(fontSize: 16.sp)),
            ),
          ],
        );
      });

    if (title != null && title.isNotEmpty) {
      setState(() {
        _markers.add(
          Marker(
            markerId: MarkerId(title),
            position: latLng,
            infoWindow: InfoWindow(title: title),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBar(title: const Text('Map Screen')),
            Expanded(
              child: GoogleMap(
                initialCameraPosition: _initialPosition,
                onMapCreated: (GoogleMapController controller) {
                  _controller = controller;
                },
                mapType: MapType.normal,
                markers: _markers,
                onTap: (LatLng latLng) => addMarker(latLng),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
