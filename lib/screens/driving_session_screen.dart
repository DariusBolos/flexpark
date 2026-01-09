import 'dart:async';

import 'package:flutter/material.dart';
import '../services/booking_service.dart';
import '../services/review_service.dart';
import '../models/car.dart';
import '../screens/review_screen.dart';

class DrivingSessionScreen extends StatefulWidget {
  const DrivingSessionScreen({super.key, required this.bookingId});

  final String bookingId;

  @override
  State<DrivingSessionScreen> createState() => _DrivingSessionScreenState();
}

class _DrivingSessionScreenState extends State<DrivingSessionScreen> {
  final BookingService _bookingService = BookingService();
  final ReviewService _reviewService = ReviewService();
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    final booking = _bookingService.getBooking(widget.bookingId);
    if (booking != null) {
      final now = DateTime.now();
      final end = booking.endDate;
      _remaining = end.isAfter(now) ? end.difference(now) : Duration.zero;
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_remaining.inSeconds > 0) {
          _remaining -= const Duration(seconds: 1);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _format(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _finishRide() async {
    final booking = _bookingService.getBooking(widget.bookingId);
    if (booking != null) {
      _bookingService.updateStatus(widget.bookingId, 'pending-owner');
    }
    if (!mounted) return;
    String? returnAddress;
    if (booking != null && booking.car.listingType == ListingType.car) {
      returnAddress = booking.car.returnAddress;
    }
    final proceed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Review pending'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your driving session has ended. The owner will confirm the vehicle/parking condition. You can leave your review while you wait.',
                ),
                if (returnAddress != null && returnAddress.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text('Return to:', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(returnAddress),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Later'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Review now'),
              ),
            ],
          ),
        ) ??
        false;
    if (!mounted) return;
    if (proceed) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ReviewScreen(bookingId: widget.bookingId),
        ),
      );
    }
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final booking = _bookingService.getBooking(widget.bookingId);
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text('Session in progress'),
      ),
      body: booking == null
          ? const Center(child: Text('Booking not found'))
          : Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    booking.car.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(booking.car.listingType == ListingType.parking ? 'Parking session' : 'Driving session',
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text('Remaining time', style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 12),
                        Text(
                          _format(_remaining),
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: booking.endDate.isAfter(booking.startDate)
                              ? 1 - (_remaining.inSeconds / booking.endDate.difference(booking.startDate).inSeconds).clamp(0.0, 1.0)
                              : 1,
                          backgroundColor: Colors.white12,
                          color: Colors.greenAccent,
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: _finishRide,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    icon: const Icon(Icons.stop_circle_outlined),
                    label: const Text('Finish & Review'),
                  ),
                ],
              ),
            ),
    );
  }
}
