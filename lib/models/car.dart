import 'package:latlong2/latlong.dart';

enum ListingType { car, parking }

class ParkingSpotDetails {
  final String dimensions;
  final bool isUnderground;
  final bool hasWeatherProtection;
  final String vehicleFitNotes;

  const ParkingSpotDetails({
    required this.dimensions,
    required this.isUnderground,
    required this.hasWeatherProtection,
    required this.vehicleFitNotes,
  });
}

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
  final ListingType listingType;
  final bool isUserOwned;
  final ParkingSpotDetails? parkingSpotDetails;
  final String? notes;
  final String? returnAddress;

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
    this.listingType = ListingType.car,
    this.isUserOwned = false,
    this.parkingSpotDetails,
    this.notes,
    this.returnAddress,
  });
}
