import 'package:flutter/material.dart';
import '../models/car.dart';
import '../models/booking.dart';
import '../services/booking_service.dart';
import 'booking_success_screen.dart';
import '../utils/responsive.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final Car car;

  const BookingConfirmationScreen({super.key, required this.car});

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 3));
  final BookingService _bookingService = BookingService();

  int get _numberOfDays => _endDate.difference(_startDate).inDays + 1;
  double get _totalPrice => widget.car.pricePerDay * _numberOfDays;

  Future<void> _selectStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _startDate) {
      setState(() {
        _startDate = picked;
        if (_endDate.isBefore(_startDate)) {
          _endDate = _startDate.add(const Duration(days: 1));
        }
      });
    }
  }

  Future<void> _selectEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _endDate) {
      setState(() => _endDate = picked);
    }
  }

  void _confirmBooking() {
    final booking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      car: widget.car,
      bookingDate: DateTime.now(),
      startDate: _startDate,
      endDate: _endDate,
      numberOfDays: _numberOfDays,
      totalPrice: _totalPrice,
    );
    _bookingService.addBooking(booking);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const BookingSuccessScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rs = context.rs;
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
          'Confirm Booking',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: rs.vSpacing(250),
              width: double.infinity,
              margin: EdgeInsets.all(rs.spacing(16)),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(rs.radius(16)),
                color: const Color(0xFF1E1E1E),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(rs.radius(16)),
                child: Image.network(
                  widget.car.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(
                        Icons.directions_car,
                        size: 80,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: rs.spacing(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.car.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: rs.spacing(8)),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.car.distance.toStringAsFixed(2)} km away',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: rs.vSpacing(24)),
                  const Text(
                    'Rental Period',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: rs.vSpacing(16)),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: _selectStartDate,
                          child: Container(
                            padding: EdgeInsets.all(rs.spacing(16)),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xFF2E2E2E),
                              ),
                              borderRadius: BorderRadius.circular(
                                rs.radius(12),
                              ),
                              color: const Color(0xFF1E1E1E),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Start Date',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[400],
                                  ),
                                ),
                                SizedBox(height: rs.spacing(8)),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today,
                                      size: 16,
                                      color: Colors.white70,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${_startDate.day}/${_startDate.month}/${_startDate.year}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: rs.spacing(16)),
                      Expanded(
                        child: GestureDetector(
                          onTap: _selectEndDate,
                          child: Container(
                            padding: EdgeInsets.all(rs.spacing(16)),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xFF2E2E2E),
                              ),
                              borderRadius: BorderRadius.circular(
                                rs.radius(12),
                              ),
                              color: const Color(0xFF1E1E1E),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'End Date',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[400],
                                  ),
                                ),
                                SizedBox(height: rs.spacing(8)),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today,
                                      size: 16,
                                      color: Colors.white70,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${_endDate.day}/${_endDate.month}/${_endDate.year}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: rs.vSpacing(24)),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Price per day',
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              '${widget.car.pricePerDay.toStringAsFixed(2)} ${widget.car.currency}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Number of days',
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              '$_numberOfDays days',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Price',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${_totalPrice.toStringAsFixed(2)} ${widget.car.currency}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Vehicle Details',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: rs.vSpacing(16)),
                  LayoutBuilder(
                    builder: (context, box) {
                      final isNarrow = box.maxWidth < 380;
                      final columns = isNarrow ? 2 : 3;
                      final spacing = rs.spacing(12);
                      final itemWidth =
                          (box.maxWidth - spacing * (columns - 1)) / columns;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: rs.vSpacing(12),
                        children: [
                          _buildDetailItem(
                            Icons.local_gas_station,
                            'Fuel',
                            widget.car.fuelType,
                            itemWidth,
                          ),
                          _buildDetailItem(
                            Icons.invert_colors,
                            'Capacity',
                            widget.car.fuelCapacity,
                            itemWidth,
                          ),
                          _buildDetailItem(
                            Icons.speed,
                            'Acceleration',
                            widget.car.acceleration,
                            itemWidth,
                          ),
                          _buildDetailItem(
                            Icons.ac_unit,
                            'Climate',
                            widget.car.coolSystem,
                            itemWidth,
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: rs.vSpacing(32)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(rs.spacing(16)),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: _confirmBooking,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5B9BD5),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: rs.vSpacing(18)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(rs.radius(12)),
              ),
            ),
            child: const Text(
              'Confirm Booking',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(
    IconData icon,
    String title,
    String value,
    double width,
  ) {
    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 32, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}
