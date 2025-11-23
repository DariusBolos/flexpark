import 'package:latlong2/latlong.dart';

class Car {
  final String id;
  final String name;
  final String imageUrl;
  final double pricePerDay;
  final String currency;
  final LatLng position;
  final double distance;
  final String fuelType;
  final String fuelCapacity;
  final String acceleration;
  final String coolSystem;

  Car({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.pricePerDay,
    required this.currency,
    required this.position,
    required this.distance,
    required this.fuelType,
    required this.fuelCapacity,
    required this.acceleration,
    required this.coolSystem,
  });
}

