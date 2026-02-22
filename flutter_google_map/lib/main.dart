import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapPage(),
    );
  }
}

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {

  late GoogleMapController mapController;

  // Position initiale (Université Gaston Berger – Saint-Louis)
  final LatLng _initialPosition = const LatLng(16.0525, -16.4632);

  // Marqueurs
  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('ugb'),
      position: LatLng(16.0525, -16.4632),
      infoWindow: InfoWindow(
        title: 'Université Gaston Berger',
        snippet: 'UGB - Saint-Louis',
      ),
    ),
    const Marker(
      markerId: MarkerId('centre'),
      position: LatLng(16.0510, -16.4680),
      infoWindow: InfoWindow(
        title: 'Centre de Calcul',
      ),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Google Map'),
        backgroundColor: Colors.blue,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _initialPosition,
          zoom: 15,
        ),
        markers: _markers,
        mapType: MapType.satellite, // 👈 comme sur ton image
        onMapCreated: (controller) {
          mapController = controller;
        },
        zoomControlsEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
