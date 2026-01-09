import '../models/car.dart';

class Booking {
  final String id;
  final Car car;
  final DateTime bookingDate;
  final DateTime startDate;
  final DateTime endDate;
  final int numberOfDays;
  final double totalPrice;
  final String status;
  final bool isFavorite;

  Booking({
    required this.id,
    required this.car,
    required this.bookingDate,
    required this.startDate,
    required this.endDate,
    required this.numberOfDays,
    required this.totalPrice,
    this.status = 'confirmed',
    this.isFavorite = false,
  });

  Booking copyWith({
    String? status,
    bool? isFavorite,
  }) {
    return Booking(
      id: id,
      car: car,
      bookingDate: bookingDate,
      startDate: startDate,
      endDate: endDate,
      numberOfDays: numberOfDays,
      totalPrice: totalPrice,
      status: status ?? this.status,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
