import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PageMapsSwitcher extends StatefulWidget {
  const PageMapsSwitcher({super.key});

  @override
  State<PageMapsSwitcher> createState() => _PageMapsSwitcherState();
}

class _PageMapsSwitcherState extends State<PageMapsSwitcher> {
  MapType _currentMapType = MapType.normal;
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _markers.addAll([
      Marker(
        markerId: const MarkerId("PNP"),
        position: const LatLng(-0.9123, 100.4656),
        infoWindow: const InfoWindow(title: "Kampus PNP"),
      ),
      Marker(
        markerId: const MarkerId("UNAND"),
        position: const LatLng(-0.9146, 100.4609),
        infoWindow: const InfoWindow(title: "Universitas Andalas"),
      ),
      Marker(
        markerId: const MarkerId("UNP"),
        position: const LatLng(-0.8932, 100.3510),
        infoWindow: const InfoWindow(title: "Universitas Negeri Padang"),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Maps Switcher"), backgroundColor: Colors.green),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(-0.9123, 100.4656),
                zoom: 13,
              ),
              mapType: _currentMapType,
              markers: _markers,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _currentMapType = MapType.normal),
                  child: const Text("Normal"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => _currentMapType = MapType.satellite),
                  child: const Text("Satellite"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => _currentMapType = MapType.hybrid),
                  child: const Text("Hybrid"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => _currentMapType = MapType.terrain),
                  child: const Text("Terrain"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
