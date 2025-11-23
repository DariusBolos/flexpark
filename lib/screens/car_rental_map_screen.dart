import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/car.dart';
import '../widgets/car_detail_modal.dart';

class CarRentalMapScreen extends StatefulWidget {
  const CarRentalMapScreen({super.key});

  @override
  State<CarRentalMapScreen> createState() => _CarRentalMapScreenState();
}

class _CarRentalMapScreenState extends State<CarRentalMapScreen> {
  final MapController _mapController = MapController();

  static const LatLng _initialPosition = LatLng(44.4268, 26.1025);

  final List<Car> _availableCars = [
    Car(
      id: '1',
      name: 'Fortuner GR',
      imageUrl: 'https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?w=400',
      pricePerDay: 45.00,
      currency: 'RON',
      position: const LatLng(44.4308, 26.1025),
      distance: 5.80,
      fuelType: 'Diesel',
      fuelCapacity: '50L',
      acceleration: '0-100km/s: 8s',
      coolSystem: 'Cool Climate',
    ),
    Car(
      id: '2',
      name: 'BMW X5',
      imageUrl: 'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=400',
      pricePerDay: 65.00,
      currency: 'RON',
      position: const LatLng(44.4228, 26.1025),
      distance: 3.20,
      fuelType: 'Petrol',
      fuelCapacity: '60L',
      acceleration: '0-100km/s: 6s',
      coolSystem: 'Cool Climate',
    ),
    Car(
      id: '3',
      name: 'Mercedes GLC',
      imageUrl: 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=400',
      pricePerDay: 55.00,
      currency: 'RON',
      position: const LatLng(44.4288, 26.0985),
      distance: 4.50,
      fuelType: 'Diesel',
      fuelCapacity: '55L',
      acceleration: '0-100km/s: 7s',
      coolSystem: 'Cool Climate',
    ),
    Car(
      id: '4',
      name: 'Audi Q7',
      imageUrl: 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=400',
      pricePerDay: 70.00,
      currency: 'RON',
      position: const LatLng(44.4248, 26.1065),
      distance: 2.10,
      fuelType: 'Diesel',
      fuelCapacity: '70L',
      acceleration: '0-100km/s: 5.5s',
      coolSystem: 'Cool Climate',
    ),
  ];

  void _onMarkerTapped(Car car) {
    _showCarDetailModal(car);
  }

  void _showCarDetailModal(Car car) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CarDetailModal(car: car),
    );
  }

  List<Marker> _buildMarkers() {
    return _availableCars.map((car) {
      return Marker(
        point: car.position,
        width: 40,
        height: 40,
        child: GestureDetector(
          onTap: () => _onMarkerTapped(car),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blue,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.directions_car,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _initialPosition,
              initialZoom: 14.0,
              minZoom: 3.0,
              maxZoom: 18.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.flexpark',
                maxZoom: 19,
              ),
              MarkerLayer(
                markers: _buildMarkers(),
              ),
            ],
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.tune, color: Colors.black),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

