import '../models/booking.dart';

class BookingService {
  static final BookingService _instance = BookingService._internal();
  factory BookingService() => _instance;
  BookingService._internal();

  final List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  void addBooking(Booking booking) {
    _bookings.add(booking);
  }

  void removeBooking(String id) {
    _bookings.removeWhere((booking) => booking.id == id);
  }

  Booking? getBooking(String id) {
    try {
      return _bookings.firstWhere((booking) => booking.id == id);
    } catch (e) {
      return null;
    }
  }

  void toggleFavorite(String id) {
    final idx = _bookings.indexWhere((b) => b.id == id);
    if (idx == -1) return;
    final updated = _bookings[idx].copyWith(isFavorite: !_bookings[idx].isFavorite);
    _bookings[idx] = updated;
  }

  void updateStatus(String id, String status) {
    final idx = _bookings.indexWhere((b) => b.id == id);
    if (idx == -1) return;
    _bookings[idx] = _bookings[idx].copyWith(status: status);
  }
}
