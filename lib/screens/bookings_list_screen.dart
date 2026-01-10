import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/booking.dart';
import '../models/car.dart';
import '../services/booking_service.dart';
import 'driving_session_screen.dart';
import '../utils/responsive.dart';

class BookingsListScreen extends StatefulWidget {
  const BookingsListScreen({super.key});

  @override
  State<BookingsListScreen> createState() => _BookingsListScreenState();
}

class _BookingsListScreenState extends State<BookingsListScreen> {
  final BookingService _bookingService = BookingService();
  final _dateFormat = DateFormat('dd/MM/yyyy');

  Future<void> _startSession(Booking booking) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DrivingSessionScreen(bookingId: booking.id),
      ),
    );
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final rs = context.rs;
    final bookings = _bookingService.bookings;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Bookings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: bookings.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.car_rental, size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No bookings yet',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Start booking cars to see them here',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(rs.spacing(16)),
              itemCount: bookings.length,
              itemBuilder: (context, index) {
                final booking = bookings[bookings.length - 1 - index];
                return _buildBookingCard(booking);
              },
            ),
    );
  }

  Widget _buildBookingCard(Booking booking) {
    final rs = context.rs;
    final isParking = booking.car.listingType == ListingType.parking;
    return Container(
      margin: EdgeInsets.only(bottom: rs.spacing(16)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(rs.radius(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: rs.vSpacing(180),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              color: Colors.grey[200],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                booking.car.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(
                        Icons.directions_car,
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(rs.spacing(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        booking.car.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          tooltip: booking.isFavorite
                              ? 'Remove from favorites'
                              : 'Add to favorites',
                          onPressed: () {
                            setState(() {
                              _bookingService.toggleFavorite(booking.id);
                            });
                          },
                          icon: Icon(
                            booking.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: booking.isFavorite
                                ? Colors.redAccent
                                : Colors.white,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            booking.status.toUpperCase(),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[800],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: rs.spacing(12)),

                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${_dateFormat.format(booking.startDate)} - ${_dateFormat.format(booking.endDate)}',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),

                SizedBox(height: rs.spacing(8)),

                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(
                      '${booking.numberOfDays} days',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),

                SizedBox(height: rs.vSpacing(16)),

                const Divider(),

                SizedBox(height: rs.spacing(8)),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Price',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(height: rs.spacing(4)),
                          Text(
                            '${booking.totalPrice.toStringAsFixed(2)} ${booking.car.currency}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            _showBookingDetails(booking);
                          },
                          icon: const Icon(Icons.info_outline),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.grey[200],
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {
                            _confirmDelete(booking);
                          },
                          icon: const Icon(Icons.delete_outline),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.red[50],
                            foregroundColor: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: rs.spacing(12)),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            _bookingService.updateStatus(
                              booking.id,
                              isParking ? 'parked' : 'in-progress',
                            );
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isParking
                                    ? 'Parking session started'
                                    : 'Driving started',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                          _startSession(booking);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isParking
                              ? Colors.deepPurple
                              : Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(
                          isParking ? Icons.local_parking : Icons.play_arrow,
                        ),
                        label: Text(
                          isParking ? 'Start Parking' : 'Start Driving',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            _bookingService.updateStatus(
                              booking.id,
                              'completed',
                            );
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Booking marked as completed'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white24),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Complete'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showBookingDetails(Booking booking) {
    final rs = context.rs;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SafeArea(
        top: false,
        child: FractionallySizedBox(
          heightFactor: 0.9,
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1E1E1E),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    rs.spacing(24),
                    rs.vSpacing(16),
                    rs.spacing(24),
                    MediaQuery.of(context).viewInsets.bottom + rs.vSpacing(24),
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: rs.spacing(40),
                            height: rs.spacing(4),
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(rs.radius(2)),
                            ),
                          ),
                        ),
                        SizedBox(height: rs.spacing(16)),

                        Text(
                          booking.car.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: rs.vSpacing(24)),

                        _buildDetailRow('Booking ID', booking.id),
                        _buildDetailRow(
                          'Booking Date',
                          '${booking.bookingDate.day}/${booking.bookingDate.month}/${booking.bookingDate.year}',
                        ),
                        _buildDetailRow(
                          'Start Date',
                          _dateFormat.format(booking.startDate),
                        ),
                        _buildDetailRow(
                          'End Date',
                          _dateFormat.format(booking.endDate),
                        ),
                        _buildDetailRow(
                          'Duration',
                          '${booking.numberOfDays} days',
                        ),
                        _buildDetailRow(
                          'Price per day',
                          '${booking.car.pricePerDay.toStringAsFixed(2)} ${booking.car.currency}',
                        ),
                        _buildDetailRow(
                          'Total Price',
                          '${booking.totalPrice.toStringAsFixed(2)} ${booking.car.currency}',
                          isTotal: true,
                        ),

                        SizedBox(height: rs.vSpacing(24)),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _bookingService.updateStatus(
                                  booking.id,
                                  booking.car.listingType == ListingType.parking
                                      ? 'parked'
                                      : 'in-progress',
                                );
                              });
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    booking.car.listingType ==
                                            ListingType.parking
                                        ? 'Parking session started'
                                        : 'Driving started',
                                  ),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              _startSession(booking);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B9BD5),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                vertical: rs.vSpacing(16),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  rs.radius(12),
                                ),
                              ),
                            ),
                            child: Text(
                              booking.car.listingType == ListingType.parking
                                  ? 'Start Parking Session'
                                  : 'Start Driving',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.rs.spacing(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              color: isTotal ? Colors.white : Colors.grey[400],
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: FontWeight.bold,
              color: isTotal ? const Color(0xFF5B9BD5) : Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(Booking booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Booking'),
        content: Text(
          'Are you sure you want to cancel your booking for ${booking.car.name}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _bookingService.removeBooking(booking.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Booking cancelled successfully'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Yes, cancel'),
          ),
        ],
      ),
    );
  }
}
