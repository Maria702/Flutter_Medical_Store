import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geocoding/geocoding.dart';

class MapSelectionScreen extends StatefulWidget {
  const MapSelectionScreen({super.key});

  @override
  _MapSelectionScreenState createState() => _MapSelectionScreenState();
}

class _MapSelectionScreenState extends State<MapSelectionScreen> {
  LatLng? selectedPosition;
  String selectedAddress = "Tap on map to select location";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Location on Map")),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: LatLng(28.6139, 77.2090), // Default: Delhi
              initialZoom: 12.0,
              onTap: (tapPosition, point) async {
                setState(() {
                  selectedPosition = point;
                });

                // Convert lat/lng to address
                List<Placemark> placemarks = await placemarkFromCoordinates(
                  point.latitude,
                  point.longitude,
                );
                Placemark place = placemarks.first;

                setState(() {
                  selectedAddress =
                      "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";
                });
              },
            ),
            children: [
              TileLayer(
                urlTemplate:
                    "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                subdomains: const ['a', 'b', 'c'],
              ),

              // Marker Layer
              if (selectedPosition != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 80,
                      height: 80,
                      point: selectedPosition!,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // Address Display
          Positioned(
            bottom: 20,
            left: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.all(15),
              color: Colors.white70,
              child: Text(
                selectedAddress,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
