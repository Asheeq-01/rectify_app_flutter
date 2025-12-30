import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:vehicle_sharing/models/vehicle.dart';
import 'package:vehicle_sharing/theme/app_theme.dart';

class MapViewScreen extends StatefulWidget {
  final List<Vehicle> vehicles;
  final Vehicle? selectedVehicle;

  const MapViewScreen({
    super.key,
    required this.vehicles,
    this.selectedVehicle,
  });

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};
  LatLng _center = const LatLng(37.7749, -122.4194); // Default: San Francisco

  @override
  void initState() {
    super.initState();
    _initializeMarkers();
  }

  void _initializeMarkers() {
    _markers.clear();
    
    for (var vehicle in widget.vehicles) {
      if (vehicle.latitude != null && vehicle.longitude != null) {
        final position = LatLng(vehicle.latitude!, vehicle.longitude!);
        
        _markers.add(
          Marker(
            markerId: MarkerId(vehicle.id),
            position: position,
            infoWindow: InfoWindow(
              title: vehicle.name,
              snippet: '\$${vehicle.pricePerDay.toStringAsFixed(0)}/day',
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              vehicle.type == 'Car' 
                  ? BitmapDescriptor.hueBlue 
                  : BitmapDescriptor.hueGreen,
            ),
          ),
        );
      }
    }

    // Set center to first vehicle or selected vehicle
    if (widget.selectedVehicle?.latitude != null && 
        widget.selectedVehicle?.longitude != null) {
      _center = LatLng(
        widget.selectedVehicle!.latitude!,
        widget.selectedVehicle!.longitude!,
      );
    } else if (widget.vehicles.isNotEmpty && 
               widget.vehicles.first.latitude != null) {
      _center = LatLng(
        widget.vehicles.first.latitude!,
        widget.vehicles.first.longitude!,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Vehicles'),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () {
              _mapController?.animateCamera(
                CameraUpdate.newLatLngZoom(_center, 14),
              );
            },
          ),
        ],
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 12,
        ),
        markers: _markers,
        myLocationEnabled: true,
        myLocationButtonEnabled: false,
        mapType: MapType.normal,
        onMapCreated: (GoogleMapController controller) {
          _mapController = controller;
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _mapController?.animateCamera(
            CameraUpdate.newLatLngZoom(_center, 14),
          );
        },
        backgroundColor: AppTheme.primaryBlue,
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }
}

