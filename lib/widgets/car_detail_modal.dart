import 'package:flutter/material.dart';
import '../models/car.dart';
import '../utils/responsive.dart';
import '../screens/booking_confirmation_screen.dart';

class CarDetailModal extends StatefulWidget {
  final Car car;
  final VoidCallback? onDelete;

  const CarDetailModal({super.key, required this.car, this.onDelete});

  @override
  State<CarDetailModal> createState() => _CarDetailModalState();
}

class _CarDetailModalState extends State<CarDetailModal> {
  void _startBooking() {
    Navigator.of(context).pop();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(car: widget.car),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    if (widget.onDelete == null) return;
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Remove listing?'),
          content: const Text(
            'This listing will disappear from the map for everyone. '
            'You can add it again later from the listing form.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
    if (shouldDelete == true) {
      widget.onDelete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;
    final rs = context.rs;
    final isParking = car.listingType == ListingType.parking;

    return SafeArea(
      top: false,
      child: FractionallySizedBox(
        heightFactor: 0.92,
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF111111),
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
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
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: rs.spacing(44),
                          height: rs.spacing(4),
                          decoration: BoxDecoration(
                            color: Colors.white10,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      SizedBox(height: rs.vSpacing(20)),
                      _buildHeroImage(rs),
                      SizedBox(height: rs.vSpacing(20)),
                      _buildHeader(car, rs, isParking),
                      SizedBox(height: rs.vSpacing(20)),
                      _buildStats(car, rs),
                      if (isParking) ...[
                        SizedBox(height: rs.vSpacing(24)),
                        _buildParkingSection(car, rs),
                      ],
                      if (car.returnAddress != null &&
                          car.returnAddress!.isNotEmpty) ...[
                        SizedBox(height: rs.vSpacing(24)),
                        _SectionLabel(title: 'Return address'),
                        SizedBox(height: rs.spacing(8)),
                        Text(
                          car.returnAddress!,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                      if (car.notes != null && car.notes!.isNotEmpty) ...[
                        SizedBox(height: rs.vSpacing(24)),
                        _SectionLabel(title: 'Notes from owner'),
                        SizedBox(height: rs.spacing(8)),
                        Text(
                          car.notes!,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                      SizedBox(height: rs.vSpacing(32)),
                      _buildActions(isParking),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeroImage(ResponsiveScale rs) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(rs.radius(18)),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Image.network(
          widget.car.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.white12,
              child: const Center(
                child: Icon(
                  Icons.directions_car,
                  size: 64,
                  color: Colors.white30,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(Car car, ResponsiveScale rs, bool isParking) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                car.name,
                style: TextStyle(
                  fontSize: rs.font(26),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: rs.spacing(12),
                vertical: rs.spacing(8),
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF1F4ED8),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '${car.pricePerDay.toStringAsFixed(0)} ${car.currency}/day',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        SizedBox(height: rs.spacing(8)),
        Row(
          children: [
            Icon(
              isParking ? Icons.local_parking : Icons.directions_car,
              size: rs.spacing(20),
              color: isParking ? Colors.deepPurpleAccent : Colors.blueAccent,
            ),
            SizedBox(width: rs.spacing(8)),
            Text(
              isParking ? 'Parking Spot' : 'Vehicle Rental',
              style: const TextStyle(color: Colors.white70),
            ),
            const Spacer(),
            Icon(
              Icons.location_on,
              size: rs.spacing(18),
              color: Colors.white54,
            ),
            SizedBox(width: rs.spacing(4)),
            Text(
              '${car.distance.toStringAsFixed(1)} km away',
              style: const TextStyle(color: Colors.white54),
            ),
          ],
        ),
        if (car.isUserOwned)
          Padding(
            padding: EdgeInsets.only(top: rs.spacing(12)),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: rs.spacing(10),
                vertical: rs.spacing(6),
              ),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.15),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                'Your listing',
                style: TextStyle(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStats(Car car, ResponsiveScale rs) {
    final specs = <_SpecData>[
      _SpecData(Icons.local_gas_station, 'Fuel', car.fuelType),
      _SpecData(Icons.invert_colors, 'Capacity', car.fuelCapacity),
      _SpecData(Icons.speed, '0-100 km/h', car.acceleration),
      _SpecData(Icons.ac_unit, 'Climate', car.coolSystem),
    ].where((spec) => spec.value.trim().isNotEmpty).toList();

    return Wrap(
      spacing: rs.spacing(12),
      runSpacing: rs.spacing(12),
      children: specs
          .map(
            (spec) => _SpecTile(
              icon: spec.icon,
              label: spec.label,
              value: spec.value,
            ),
          )
          .toList(),
    );
  }

  Widget _buildParkingSection(Car car, ResponsiveScale rs) {
    final details = car.parkingSpotDetails;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel(title: 'Parking details'),
        SizedBox(height: rs.spacing(12)),
        if (details != null)
          Column(
            children: [
              _ParkingDetailRow(label: 'Dimensions', value: details.dimensions),
              _ParkingDetailRow(
                label: 'Underground',
                value: details.isUnderground ? 'Yes' : 'No',
              ),
              _ParkingDetailRow(
                label: 'Weather protection',
                value: details.hasWeatherProtection ? 'Covered' : 'Open',
              ),
              _ParkingDetailRow(
                label: 'Vehicle fit',
                value: details.vehicleFitNotes,
              ),
            ],
          )
        else
          const Text(
            'Owner did not provide extra parking details.',
            style: TextStyle(color: Colors.white54),
          ),
      ],
    );
  }

  Widget _buildActions(bool isParking) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          onPressed: _startBooking,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: isParking
                ? Colors.deepPurple
                : const Color(0xFF1F4ED8),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          icon: Icon(isParking ? Icons.local_parking : Icons.event_available),
          label: Text(isParking ? 'Reserve Spot' : 'Book Vehicle'),
        ),
        if (widget.onDelete != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: OutlinedButton.icon(
              onPressed: _confirmDelete,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                foregroundColor: Colors.redAccent,
                side: const BorderSide(color: Colors.redAccent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Remove listing'),
            ),
          ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String title;

  const _SectionLabel({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
    );
  }
}

class _SpecTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SpecTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _ParkingDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _ParkingDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecData {
  final IconData icon;
  final String label;
  final String value;

  const _SpecData(this.icon, this.label, this.value);
}
